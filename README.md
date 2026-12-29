# Scratch for Java - Code the Classics

Reimplementations of the games from *Code the Classics Volume 1* and *Code the Classics Volume 2* by Raspberry Pi Press, using [Scratch for Java](https://scratch4j.openpatch.org/) 7.4. They run on the desktop and in the browser with [Codebude](https://codebude.openpatch.org/):

Volume 1:

- Boing
- Cavern
- Myriapod
- Substitute Soccer
- Infinite Bunner

Volume 2:

- Avenger
- Beat Streets
- Eggzy
- Kinetix
- Leading Edge

Download the Scratch for Java 7.4 jar (`scratch-<version>-all.jar`, https://scratch4j.openpatch.org/download) and put it into the `+libs` folder. It runs on Windows, macOS and Linux.

This repo works in Scratch for Java Studio and in VS Code. In Codebude there is nothing to install, see [below](#codebude). For IntelliJ or Eclipse you need to configure the path to the library yourself.

Run the `main` method of each game's `Game` class to start it (for example `boing.Game`).

## Keeping the examples simple

Use stages, sprites, costumes, sounds and `run()` directly. Keep helpers specific to their game, and use library features before adding another abstraction.

To compile and run from the repository root on Linux or macOS:

```sh
mkdir -p build
javac -cp '+libs/*' -d build */*.java
java -cp '+libs/*:build' boing.Game
```

On Windows, use `;` instead of `:` in the runtime classpath.

## Codebude

The games also run in the browser, in [Codebude](https://codebude.openpatch.org/), which brings Scratch for Java 7.4 with it. Each
[release](https://github.com/openpatch/scratch-for-java-code-the-classics/releases) has one zip per game
(`boing-codebude-<version>.zip`): create a Java project, import the zip, open the `Game` class and press Run.

To build the zips yourself (into `dist/`):

```sh
tools/release.sh              # all games
tools/release.sh dev boing    # only this one
```

## Assets Attribution

All sound files and images are adapted from *Code the Classics Volume 1* and *Code the Classics Volume 2* by Russell Barnes, Raspberry Pi Press.  
Licensed under [CC BY-NC-SA 3.0](https://creativecommons.org/licenses/by-nc-sa/3.0/).  
These assets are non-commercial and must be shared under the same license.
