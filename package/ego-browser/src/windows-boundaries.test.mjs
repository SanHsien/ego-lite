import test from "node:test";
import assert from "node:assert/strict";
import { buildFindElementJs } from "../dist/src/element-resolver.js";
import {
  startFixtureServer,
  closeFixtureServer,
} from "../scripts/real-browser-e2e/fixture.mjs";

test("locator data round trips as one string literal", () => {
  const text = 'a"\\\n<>&\u2028\u2029😀';
  const expression = buildFindElementJs("xpath=" + text);
  const literal = expression.match(/document\.evaluate\(("[^"]*")/)[1];
  assert.equal(JSON.parse(literal), text);
  assert.doesNotMatch(literal, /[<>&\n\u2028\u2029]/);
});

test("fixture accepts only the supported payload size", async (t) => {
  const { server, baseUrl } = await startFixtureServer("size-check");
  t.after(() => closeFixtureServer(server));
  for (const n of ["4096", "4097", "-1", "NaN"]) {
    const response = await fetch(baseUrl + "/api/bytes?n=" + n);
    assert.equal((await response.text()).length, n === "4096" ? 4096 : 0);
  }
});
