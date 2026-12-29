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
