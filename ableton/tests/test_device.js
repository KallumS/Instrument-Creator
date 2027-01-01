/* The Max for Live device, run in Node on a pretend Max and a pretend Live.
 *   python3 ableton/kit/build.py ableton/device.json && node --test ableton/tests/ */
'use strict';
const test = require('node:test');
const assert = require('node:assert');
const fs = require('node:fs');
const path = require('node:path');
const suite = require('../kit/test/audio_suite.js');
const { compare } = require('../kit/test/gen_compare.js');
require('../kit/test/palette_suite.js')();

const ROOT = path.join(__dirname, '..', '..');
const JSFX = path.join(ROOT, 'Instrument-Creator.jsfx');
const memory = require('../device.json').memory;   // the device's own: eight voices need 655360
suite({ bundle: path.join(__dirname, '..', 'InstrumentCreator.js'), maxpat: path.join(__dirname, '..', 'InstrumentCreator.maxpat'),
        jsfx: JSFX, name: 'Instrument Creator', window: [940, 720], memory, instrument: true, vary: 1 });

test('every built-in instrument sounds in gen~ as it does in the runtime', () => {
  const text = fs.readFileSync(JSFX, 'utf8');
  const fx = require('../kit/runtime/jsfx.js');
  const sl = new fx.JSFX(text).file.sliders.find((s) => s.index === 1);
  const notes = [[0, 0x90, 60, 110], [12000, 0x80, 60, 0], [13000, 0x90, 67, 80]];
  for (let k = sl.min; k <= sl.max; k++) {
    const r = compare(text, { seconds: 0.4, midi: notes, sliders: { 1: k }, memory });
    assert.ok(r.worst < 1e-6, 'instrument ' + k + ': worst ' + r.worst + ' at ' + r.at);
  }
});

test('the window’s Play C4 plays C4 in gen~ for 1.2 seconds', () => {
  const { load } = require('../kit/test/max.js');
  const d = load(path.join(__dirname, '..', 'InstrumentCreator.js'), { width: 940, height: 720 });
  d.send('bang'); d.send('mqname', 'mq-1');
  d.run(50);
  d.ctx.fx.setVar('aud_note', 60); d.ctx.fx.setVar('aud_req', 1);
  d.run(20);
  const mq = d.buffers['mq-1'];
  assert.deepStrictEqual(Array.from(mq.slice(0, 4)), [1, 0x190, 60, 100]);
  assert.strictEqual(d.ctx.fx.getVar('aud_on'), 1, 'the window shows it playing');
  d.run(1300);
  assert.deepStrictEqual([mq[0]].concat(Array.from(mq.slice(4, 7))), [2, 0x180, 60, 0]);
  assert.strictEqual(d.ctx.fx.getVar('aud_on'), 0);
});

// The voices still held after `seconds`, in the runtime; and gen~ held to it, sample for sample.
function held(midi, sliders, seconds) {
  const text = fs.readFileSync(JSFX, 'utf8');
  const J = require('../kit/runtime/jsfx.js');
  const same = compare(text, { seconds, midi, sliders, memory });
  assert.ok(same.worst < 1e-6, 'gen~ differs by ' + same.worst + ' at ' + same.at);
  const fx = new J.JSFX(text, { sampleRate: 48000 });
  Object.keys(sliders).forEach((k) => fx.setSliderByIndex(+k, sliders[k]));
  fx.init(48000);
  const out = [new Float32Array(32), new Float32Array(32)], todo = midi.slice();
  for (let b = 0; b < seconds * 48000; b += 32) {
    const ev = [];
    while (todo.length && todo[0][0] < b + 32) ev.push({ offset: 0, data: todo.shift().slice(1) });
    fx.process(32, null, out, ev);
  }
  const at = (i) => fx.rd(i), notes = [];
  for (let v = 0; v < 8; v++) if (at(v * 512) && at(v * 512 + 3)) notes.push(at(v * 512 + 1));
  return notes.sort((a, b) => a - b);
}
const REED = { 1: 0, 2: 0, 3: 5 };

test('eight notes sound together in gen~, and all let go', () => {
  const chord = [48, 52, 55, 59, 62, 65, 69, 72];
  const on = chord.map((n) => [0, 0x90, n, 100]), off = chord.map((n) => [9600, 0x80, n, 0]);
  assert.deepStrictEqual(held(on, REED, 0.15), chord);
  assert.deepStrictEqual(held(on.concat(off), REED, 0.3), []);
});

test('Play C4 and a key held on C4 do not end each other in gen~', () => {
  for (const mode of [0, 1]) {
    const s = Object.assign({ 19: mode }, REED);
    const both = [[0, 0x90, 60, 100], [2400, 0x190, 60, 100]];
    assert.deepStrictEqual(held(both.concat([[4800, 0x180, 60, 0]]), s, 0.2), [60], 'the key is still down');
    assert.deepStrictEqual(held(both.concat([[4800, 0x80, 60, 0]]), s, 0.2), [60], 'Play C4 is still playing');
    assert.deepStrictEqual(held(both.concat([[4800, 0x180, 60, 0], [7200, 0x80, 60, 0]]), s, 0.2), []);
  }
});

test('a chord is turned down in gen~, and one note is not', () => {
  const src = fs.readFileSync(JSFX, 'utf8'), plain = src.replace('CHORD_POW = 0.35;', 'CHORD_POW = 0;');
  assert.notStrictEqual(src, plain);
  const J = require('../kit/runtime/jsfx.js');
  const sound = (text, notes) => {
    const midi = notes.map((n) => [0, 0x90, n, 100]);
    const same = compare(text, { seconds: 0.3, midi, sliders: REED, memory });
    assert.ok(same.worst < 1e-6, 'gen~ differs by ' + same.worst);
    const fx = new J.JSFX(text, { sampleRate: 48000 });
    Object.keys(REED).forEach((k) => fx.setSliderByIndex(+k, REED[k]));
    fx.init(48000);
    const out = [new Float32Array(32), new Float32Array(32)], all = [];
    for (let b = 0; b < 14400; b += 32) {
      fx.process(32, null, out, b ? [] : midi.map((e) => ({ offset: 0, data: e.slice(1) })));
      all.push(...out[0]);
    }
    return { y: all, gain: fx.getVar('chord_g') };
  };
  const rms = (y) => Math.sqrt(y.slice(7200).reduce((a, x) => a + x * x, 0) / 7200);
  // (the reed's breath is noise, never the same twice: its gain says it is untouched)
  assert.strictEqual(sound(src, [60]).gain, 1, 'one note is as it was');
  const chord = [48, 52, 55, 59, 62, 65, 69, 72];
  const dB = 20 * Math.log10(rms(sound(src, chord).y) / rms(sound(plain, chord).y));
  assert.ok(dB < -3 && dB > -7, 'eight notes moved by ' + dB + ' dB');
});

test('a locked part outlives Surprise Me, and the lock is kept with the set', () => {
  const J = require('../kit/runtime/jsfx.js');
  const open = () => { const fx = new J.JSFX(fs.readFileSync(JSFX, 'utf8'), { sampleRate: 48000 }); fx.init(48000); return fx; };
  const { load } = require('../kit/test/max.js');
  const d = load(path.join(__dirname, '..', 'InstrumentCreator.js'), { width: 940, height: 720 });
  d.send('bang'); d.run(50);
  const fx = d.ctx.fx, sl = (i) => fx.getVar('slider' + i);
  const press = (word, nth) => { d.click(word, nth); d.paint(); d.ctx.ondrag(0, 0, 0); d.paint(); d.run(100); d.paint(); };
  press('Air Column'); press('Lock'); press('Done');
  assert.strictEqual(fx.getVar('part_lock'), 4, 'Lock in the element’s picker');
  fx.setVar('part_lock', 4 + 64);                           // and the coupler
  const was = [3, 4, 6, 7].map(sl), moved = new Set();
  const all = () => Array.from({ length: 12 }, (_, i) => sl(i + 1));
  const first = all();
  for (let k = 0; k < 12; k++) {
    press('Surprise Me');
    all().forEach((v, i) => { if (v !== first[i]) moved.add(i + 1); });
  }
  assert.deepStrictEqual([3, 4, 6, 7].map(sl), was);
  assert.deepStrictEqual([...moved].sort((a, b) => a - b), [1, 2, 5, 8, 9, 10, 11, 12]);
  const again = open();
  again.deserialize(fx.serialize()); again.runSection('slider');
  assert.strictEqual(again.getVar('part_lock'), 68);
});
