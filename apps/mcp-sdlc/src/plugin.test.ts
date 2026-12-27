import { readFileSync } from 'node:fs';
import { describe, expect, it } from 'vitest';
import { SKILL_NAMES } from './skills.generated';

const manifest = JSON.parse(
  readFileSync(new URL('../../../.claude-plugin/plugin.json', import.meta.url), 'utf8'),
);

describe('plugin manifest', () => {
  // Listed explicitly so hosts that scan skills/ recursively skip in-progress/.
  it('lists exactly the skills the server serves', () => {
    expect([...manifest.skills].sort()).toEqual(SKILL_NAMES.map((n) => `./skills/${n}`).sort());
  });
});
