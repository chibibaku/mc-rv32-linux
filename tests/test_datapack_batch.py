"""Checks for configurable instruction batches and generated datapacks."""

from pathlib import Path
import tempfile
import unittest

from mcvm.datapack import MAX_BATCH, generate


class BatchGenerationTests(unittest.TestCase):
    def test_invalid_batch_is_rejected_before_writing(self):
        with tempfile.TemporaryDirectory() as temp:
            output = Path(temp) / "pack"
            for batch in (0, -1, MAX_BATCH + 1, True, 1.5):
                with self.subTest(batch=batch), self.assertRaises(ValueError):
                    generate(output, batch=batch)
                self.assertFalse(output.exists())

    def test_generated_chunks_cover_every_supported_batch(self):
        with tempfile.TemporaryDirectory() as temp:
            generate(Path(temp), batch=73)
            functions = Path(temp) / "data" / "mcvm" / "function"
            load = (functions / "load.mcfunction").read_text()
            self.assertIn("unless score #batch_limit vm matches", load)
            self.assertIn("set #batch_limit vm 73", load)
            chunks = {}
            for path in (functions / "batch").glob("*.mcfunction"):
                size = int(path.stem)
                chunks[size] = path.read_text().splitlines().count("function mcvm:step")
            for batch in range(1, MAX_BATCH + 1):
                self.assertEqual(sum(count for size, count in chunks.items() if batch & size), batch)


if __name__ == "__main__":
    unittest.main()
