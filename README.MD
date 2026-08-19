## DocBoy Test Suite

Collection of test roms for GameBoy and GameBoy Color (written to support the accurate development
of the [DocBoy](https://github.com/Docheinstein/docboy) emulator).

### Results

The tests of this suite are either **logic** tests or **visual** tests.

The output of a **logic** tests is either **horizontal** lines if the test is **passed** or **vertical** lines if the test is **failed**.


**Success (DMG)**\
![Success DMG](results/dmg/success.png)

**Fail (DMG)**\
![Fail](results/dmg/fail.png)

**Success (CGB)**\
![Success CGB](results/cgb/success.png)

**Fail (CGB)**\
![Fail](results/cgb/fail.png)

For all the other **visual** tests you can find the expected output in the `results` folder.

## Build

Ensure you have installed [rgbds](https://github.com/gbdev/rgbds) and you have `rgbasm`, `rgblink` and `rgbfix` in your path.

To build all the tests:

```
make
```