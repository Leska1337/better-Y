<div align="center">

![Logo](./screenshots/plus_logo.png)

# better-Y

A mod of the stock launcher for the **innioasis Y1**, based on 3.1.2 firmware

</div>

## What it adds
>[!NOTE]
>There's a "better-Y" tab inside the Options menu — adjust the settings marked with ⚙️ to suit your needs. <br>
>Within this tab press and hold the top button on the desired option to display its description and how it works.

### System

<details>
<summary>⚙️ <b>Customizable screensaver</b></summary>
<div>
<p></p>

When the Sleep time that you set in settings runs out, a screensaver appears.

- Settings with live preview: 
  - Style (Clock / Clock & Date / Currently playing song) — on the left, in the center or on the right
  - Brightness
  - Background (Light / Dark / Theme background / Custom background)
  - Background tint (Light / Dark / Theme color)
  - Clock and text colors (Light / Dark / Theme color)
- To set a Custom background (does not change when you switch themes): 
  - Photos → Select an image → Set as → Screensaver
  - Settings → Wallpaper → Screensaver 
- To set a Theme background (changes automatically when you switch themes) see the "Extended theme support" section below

<table border="0" style="border-collapse: collapse; border: none; margin: 0; width: auto;">
  <!-- ВЕРХНИЙ РЯД: ДВЕ КАРТИНКИ -->
  <tr style="border: none; background: transparent; vertical-align: top;">
    <!-- Первая колонка (без отступа слева) -->
    <td width="400" align="center" valign="top" style="border: none; padding: 0 15px 0 0; width: 1px;">
      <img src="./screenshots/1.2.0/screensaver_clock_date.png" alt="Screensaver Clock & Date" width="373" style="display: block; max-width: none; margin: 0;">
      <div align="center" style="padding-top: 8px; font-size: 14px; line-height: 1.4; text-align: center;">
        Clock & Date, center
      </div>
    </td>
    <!-- Вторая колонка -->
    <td width="400" align="center" valign="top" style="border: none; padding: 0 0 0 15px; width: 1px;">
      <img src="./screenshots/1.2.0/screensaver_song.png" alt="Screensaver Playing song" width="373" style="display: block; max-width: none; margin: 0;">
      <div align="center" style="padding-top: 8px; font-size: 14px; line-height: 1.4; text-align: center;">
        Currently playing song, right
      </div>
    </td>
  </tr>

  <!-- ОТСТУП МЕЖДУ РЯДАМИ -->
  <tr style="border: none; background: transparent; height: 20px;">
    <td colspan="2" valign="top" style="border: none; padding: 0;"></td>
  </tr>

  <!-- НИЖНИЙ РЯД: ТРЕТЬЯ И ЧЕТВЕРТАЯ КАРТИНКИ РЯДОМ -->
  <tr style="border: none; background: transparent; vertical-align: top;">
    <!-- Третья картинка -->
    <td width="400" align="center" valign="top" style="border: none; padding: 0 15px 0 0; width: 1px;">
      <img src="./screenshots/1.2.0/screensaver_clock.png" alt="Screensaver Clock center" width="373" style="display: block; max-width: none; margin: 0;">
      <div align="center" style="padding-top: 8px; font-size: 14px; line-height: 1.4; text-align: center;">
        Clock, center
      </div>
    </td>
    <!-- Четвертая картинка -->
    <td width="400" align="center" valign="top" style="border: none; padding: 0 0 0 15px; width: 1px;">
      <img src="./screenshots/1.2.0/screensaver_clock2.png" alt="Screensaver Clock left" width="373" style="display: block; max-width: none; margin: 0;">
      <div align="center" style="padding-top: 8px; font-size: 14px; line-height: 1.4; text-align: center;">
        Clock, left, dark text
      </div>
    </td>
  </tr>
</table>

</div>
</details>

<details>
<summary>⚙️ <b>.m3u/.m3u8 playlists import/export</b></summary>
<div>
<p></p>

- **Import**: better-Y → Tools → "Import M3U playlists" - it reads the `.m3u` and `.m3u8` files from `\Playlists\` on the SD card. A song is found by its path, or by its file name when the path leads nowhere. If a playlist with that name exists on the player, you can replace it, add the missing songs or create a new one. Songs that were not found are listed at the end.
- **Export**: hold the top button on a playlist (or on several selected ones) and pick "Export to m3u". Favorites exported this way is imported back into Favorites.
- You can specify the music folder that you use on your PC during the import or by editing `\better-Y\music_path.txt`. That way, exported playlists will open from anywhere on your computer. The folder on the PC must have the same structure as `\Music\` on the player.

</div>
</details>

<details>
<summary>⚙️ <b>Favorites system</b></summary>
<div>
<p></p>

<table border="0" style="border-collapse: collapse; border: none; width: max-content;">
  <!-- Первая строка: Картинки и их отдельные подписи -->
  <tr style="border: none; background: transparent; vertical-align: top;">
        <!-- Первая колонка -->
    <td width="400" align="center" valign="top" style="border: none; padding: 0 15px 0 0; width: 1px;">
      <img src="./screenshots/favorites_1.png" alt="Now Playing with the song added to Favorites" width="373" style="display: block; max-width: none; margin: 0 auto;">
      <div align="center" style="padding-top: 8px; font-size: 14px; line-height: 1.4; text-align: center;">
        You can add and remove songs from your favorites by tapping the heart icon in Now Playing
      </div>
    </td>
    <!-- Вторая колонка -->
    <td width="400" align="center" valign="top" style="border: none; padding: 0 0 0 15px; width: 1px;">
      <img src="./screenshots/favorites_2.png" alt="Context menu with the Add to Favorites item" width="373" style="display: block; max-width: none; margin: 0 auto;">
      <div align="center" style="padding-top: 8px; font-size: 14px; line-height: 1.4; text-align: center;">
        Alternatively, you can add songs to the "Favorites" playlist just as you would to any other playlist; the likes will be added or removed automatically
      </div>
    </td>

  </tr>
  <!-- Вторая строка: Общий текст по центру -->
  <tr style="border: none; background: transparent;">
    <td colspan="2" align="center" valign="top" style="border: none; padding-top: 20px; text-align: center; font-size: 15px; line-height: 1.5;">
      When you turn off this setting, the playlist and the likes you've given aren't deleted - they're simply hidden
    </td>
  </tr>
</table>
</div>
</details>

<details>
<summary>⚙️ <b>After deleting a song also delete the folder it was stored in</b> — only if it is empty</summary>
<div>
<p></p>

When songs or albums are deleted, the folders that held them are deleted as well, if they are left
empty.

A folder holding nothing but external covers (`cover.*` and `folder.*`), lyrics (`*.lrc`) and empty
folders counts as empty and goes too.

This does not apply to the Folders section, where deleting works as usual.
</div>
</details>

<details>
<summary>⚙️ <b>Better keyboard and typing</b> — case switch, caps lock, three layouts</summary>
<div>
<p></p>

<table border="0" style="border-collapse: collapse; border: none; width: max-content;">
  <!-- Первая строка: Картинки и их отдельные подписи -->
  <tr style="border: none; background: transparent; vertical-align: top;">
        <!-- Первая колонка -->
    <td width="400" align="center" valign="top" style="border: none; padding: 0 15px 0 0; width: 1px;">
      <img src="./screenshots/keyboard_1.png" alt="On-screen keyboard on the Latin layout, its EN badge shown" width="373" style="display: block; max-width: none; margin: 0 auto;">
    </td>
    <!-- Вторая колонка -->
    <td width="400" align="center" valign="top" style="border: none; padding: 0 0 0 15px; width: 1px;">
      <img src="./screenshots/keyboard_2.png" alt="On-screen keyboard on the punctuation and digits layout" width="373" style="display: block; max-width: none; margin: 0 auto;">
    </td>
</table>
<br>

- Top button hold — change the keyboard layout
- Play button press — switch between uppercase/lowercase letters
- Play button hold — CapsLock
</div>
</details>

<details>
<summary><b>⚙️ Data backup</b> — settings, likes, playlists, bookmarks and reading progress</summary>
<div>
<p></p>

Updating the firmware with an updater wipes the app data, but not the SD card. "Data backup" saves your data to `/better-Y/backup/` on the SD card and loads it back.

Along with the better-Y settings, the archive keeps the theme, the stock settings, the library with
playlists, bookmarks and audiobook progress. Bluetooth devices can't be saved.

The five newest archives are kept. After loading one the player restarts.

</div>
</details>

<p>&#9679;&ensp;⚙️ <b>Disable auto screen lock while reading lyrics and books</b></p>

<p>&#9679;&ensp;⚙️ <b>Hold center button for 5 seconds to shut down</b> — releasing the button while a notice is visible cancels the shutdown process</p>

<details>
<summary><b>Cover Flow</b> — with iPod-like animations and customization</summary>
<div>
<p></p>

- Pressing the bottom button twice takes you to the currently playing album.
- To change the cover art displayed in the album list, open the track list, select a song with the desired cover art, open the context menu, and select "Set as album cover". To revert the change, open the context menu on the album and select "Reset cover". The changes you make will appear in the Albums as well as in Cover Flow, and vice versa.

<table border="0" style="border-collapse: collapse; border: none; margin: 0; width: auto;">
  <!-- ВЕРХНИЙ РЯД: ДВЕ КАРТИНКИ -->
  <tr style="border: none; background: transparent; vertical-align: top;">
    <!-- Первая колонка (без отступа слева) -->
    <td width="400" align="center" valign="top" style="border: none; padding: 0 15px 0 0; width: 1px;">
      <img src="./screenshots/1.2.0/cover_flow_1.png" alt="Cover Flow 1" width="373" style="display: block; max-width: none; margin: 0;">
      <div align="center" style="padding-top: 8px; font-size: 14px; line-height: 1.4; text-align: center;">
              Cover Flow with 5 albums on screen
      </div>
    </td>
    <!-- Вторая колонка -->
    <td width="400" align="center" valign="top" style="border: none; padding: 0 0 0 15px; width: 1px;">
      <img src="./screenshots/1.2.0/cover_flow_2.png" alt="Cover Flow 2" width="373" style="display: block; max-width: none; margin: 0;">
      <div align="center" style="padding-top: 8px; font-size: 14px; line-height: 1.4; text-align: center;">
        Album tracklist
      </div>
    </td>
  </tr>

  <!-- ОТСТУП МЕЖДУ РЯДАМИ -->
  <tr style="border: none; background: transparent; height: 20px;">
    <td colspan="2" valign="top" style="border: none; padding: 0;"></td>
  </tr>

  <!-- НИЖНИЙ РЯД: ТРЕТЬЯ И ЧЕТВЕРТАЯ КАРТИНКИ РЯДОМ -->
  <tr style="border: none; background: transparent; vertical-align: top;">
    <!-- Третья картинка -->
    <td width="400" align="center" valign="top" style="border: none; padding: 0 15px 0 0; width: 1px;">
      <img src="./screenshots/1.2.0/cover_flow_3.png" alt="Cover Flow 3" width="373" style="display: block; max-width: none; margin: 0;">
      <div align="center" style="padding-top: 8px; font-size: 14px; line-height: 1.4; text-align: center;">
        Press and hold the top button to open the context menu
      </div>
    </td>
    <!-- Четвертая картинка -->
    <td width="400" align="center" valign="top" style="border: none; padding: 0 0 0 15px; width: 1px;">
      <img src="./screenshots/1.2.0/cover_flow_4.png" alt="Cover Flow 4" width="373" style="display: block; max-width: none; margin: 0;">
      <div align="center" style="padding-top: 8px; font-size: 14px; line-height: 1.4; text-align: center;">
        Available settings
      </div>
    </td>
  </tr>
</table>

</div>
</details>

<details>
<summary><b>Custom scroll wheel sounds</b> — in the new Key Tone menu, along with the ability to turn the sound on and off and adjust the volume</summary>
<div>
<p></p>

- Global sounds (which will appear in Key tone section for all themes) are stored in `/better-Y/key-tone/`: any name, mp3/ogg/wav.
- To add Theme sounds (changes automatically when you switch themes):
1. Place your sound with the name `key-tone.*` in the theme folder. `*mp3/ogg/wav`
2. Go to the Key tone section and switch Sound to Theme
3. Go to Themes, select a theme, hold the top button, and click Save config

</div>
</details>

<details>
<summary><b>Play queue implementation</b></summary>
<div>
<p></p>

<table border="0" style="border-collapse: collapse; border: none;">
  <tr style="border: none; background: transparent; vertical-align: top;">
    <!-- Первая колонка -->
    <td width="400" align="center" valign="top" style="border: none; padding: 0 15px 0 0; width: 1px;">
      <img src="./screenshots/queue_1.png" alt="Queue screen listing what plays next" width="373" style="display: block; max-width: none; margin: 0 auto;">
      <div align="center" style="padding-top: 8px; font-size: 14px; line-height: 1.4; text-align: center;">
        Depending on your settings, you can open the queue by pressing the top button in "Now Playing" screen or by using the corresponding interactive button
      </div>
    </td>
    <!-- Вторая колонка -->
    <td width="400" align="center" valign="top" style="border: none; padding: 0 0 0 15px; width: 1px;">
      <img src="./screenshots/queue_2.png" alt="Context menu with the Add to queue item" width="373" style="display: block; max-width: none; margin: 0 auto;">
      <div align="center" style="padding-top: 8px; font-size: 14px; line-height: 1.4; text-align: center;">
        You can add a song to the queue using the 'Add to Queue' button in the context menu, which appears almost everywhere. A queued track slots in right after the current song
      </div>
    </td>
  </tr>
</table>
</div>
</details>

<details>
<summary><b>Extended theme support</b> — themes work as usual, plus: screens that were previously hardcoded now use the theme designs and everything new adapts to them; themes can now store their own screensaver, USB connection screen and Cover Flow backgrounds and better-Y icon</b></summary>
<div>
<p></p>

<p><img src="./screenshots/themes_support.png" alt="Queue screen with custom themes"></p>

> [!NOTE] In the future, you won't have to do this manually. Support for better-Y will be added to the [theme editor](themes.innioasis.app/studio-test/).

To add images exclusive to better-Y:
1. Place the images you want to add into the theme folder
2. Go to Themes, select your theme, hold down the top button, and click Save config. A file named better-Y.json will be created in the theme folder
3. Open it on your PC, find the lines in the "images" section, and enter the names of your files inside quotation marks
4. Save the changes and reapply your theme

> [!TIP]
> <table border="0" style="border-collapse: collapse; border: none; width: max-content;">
  <!-- Первая строка: Картинки и их отдельные подписи -->
  <tr style="border: none; background: transparent; vertical-align: top;">
        <!-- Первая колонка -->
    <td width="400" align="center" valign="top" style="border: none; padding: 0 15px 0 0; width: 1px;">
      <img src="./screenshots/1.2.0/themes_config_1.png" alt="Config tip 1" width="373" style="display: block; max-width: none; margin: 0 auto;">
      <div align="center" style="padding-top: 8px; font-size: 14px; line-height: 1.4; text-align: center;">
        Each new background takes up memory. By default, the theme’s "Global Wallpaper" is used, which does not take up any additional memory. If you’re satisfied with how the screens look with it, don’t add backgrounds.
      </div>
    </td>
    <!-- Вторая колонка -->
    <td width="400" align="center" valign="top" style="border: none; padding: 0 0 0 15px; width: 1px;">
      <img src="./screenshots/1.2.0/themes_config_2.png" alt="Config tip 2" width="373" style="display: block; max-width: none; margin: 0 auto;">
      <div align="center" style="padding-top: 8px; font-size: 14px; line-height: 1.4; text-align: center;">
        You can use a single image for multiple screens, and it will be reused without consuming additional memory: do not duplicate and rename the same image for different screens
      </div>
    </td>
</table>

</div>
</details>

<details>
<summary><b>Theme configs</b> — better-Y settings saved inside a theme</summary>
<div>
<p></p>

- You can save your current settings to the `better-Y.json` file, which will appear in the selected theme's folder and will be loaded when you switch themes.
- To do this, press and hold the top button on the desired theme and select Save config. A theme with a saved config will be marked with the better-Y icon.
- The following settings are saved:
  - Now Playing: style (except for "tilt the cover").
  - Menu: style.
  - Status bar: style and text color.
  - Screensaver: style (except for "brightness").
  - Key tone: sound.

</div>
</details>

<details>
<summary><b>Rockbox support</b> — a previously hidden menu item has been added that allows you to switch between better-Y and rockbox-y1 v0.6+</summary>
<div>
<p></p>

<table border="0" style="border-collapse: collapse; border: none;">
  <tr style="border: none; background: transparent; vertical-align: top;">
    <!-- Первая колонка -->
    <td width="400" align="center" valign="top" style="border: none; padding: 0 15px 0 0; width: 1px;">
      <img src="./screenshots/1.2.0/rockbox_switch.png" alt="Rockbox switch" width="373" style="display: block; max-width: none; margin: 0 auto;">
      <div align="center" style="padding-top: 8px; font-size: 14px; line-height: 1.4; text-align: center;">
        It is located in the Settings and supports custom themes
      </div>
    </td>
</table>

</div>
</details>

<details>
<summary><b>A proper cache system</b> — no more text and images blinking, system works faster</summary>
<div>
<p></p>

<table border="0" style="border-collapse: collapse; border: none;">
  <tr style="border: none; background: transparent; vertical-align: top;">
    <!-- Первая колонка -->
    <td width="400" align="center" valign="top" style="border: none; padding: 0 15px 0 0; width: 1px;">
      <img src="./screenshots/cache_1.png" alt="better-Y menu with the Cache library dialog open" width="373" style="display: block; max-width: none; margin: 0 auto;">
      <div align="center" style="padding-top: 8px; font-size: 14px; line-height: 1.4; text-align: center;">
        The cache builds itself as you use the player, and "Cache library" button does the whole library in one go
      </div>
    </td>
    <!-- Вторая колонка -->
    <td width="400" align="center" valign="top" style="border: none; padding: 0 0 0 15px; width: 1px;">
      <img src="./screenshots/cache_2.png" alt="Clear cache dialog with the size of every category" width="373" style="display: block; max-width: none; margin: 0 auto;">
      <div align="center" style="padding-top: 8px; font-size: 14px; line-height: 1.4; text-align: center;">
        It costs roughly 4 MB per 1000 songs. It may be larger even with the same number of songs, depending on the number of albums
      </div>
    </td>
  </tr>
</table>
</div>
</details>


<details>
<summary><b>Existing song navigation logic changes</b></summary>
<div>
<p></p>

The track-switching functionality, repeat and shuffle behavior have been updated. <br>
Also, selecting a currently playing song from the list no longer starts it from the beginning

</div>
</details>

<p>&#9679;&ensp;<b>Based on 3.1.2 firmware</b> — AirPods fix included</p>

<p>&#9679;&ensp;<b>.opus, .ogg/oga and .m4b support</b> — chapters of .m4b are not supported yet</p>

<p>&#9679;&ensp;<b>Scroll and overall optimizations</b> — every menu is faster and more responsive, the library scans quicker</p>

<p>&#9679;&ensp;<b>Double press of the play button opens "Now Playing"</b> — from everywhere</p>

<p>&#9679;&ensp;<b>"Update library"</b> — re-reads metadata and cover art for songs already in the library if you have changed it</p>

<p>&#9679;&ensp;<b>Scroll wheel is silent while the screen is off</b> — the player no longer clicks in a pocket when Key lock is off</p>

<p>&#9679;&ensp;<b>Force reboot</b> — press and hold the top + bottom buttons</p>

<p>&#9679;&ensp;<b>Improved support for text encodings</b> — for Cyrillic, Greek, Hebrew and Thai</p>

<p>&#9679;&ensp;<b>Russian now supports fonts from custom themes</b></p>

<p>&#9679;&ensp;<b>And A LOT fixes and corrections</b></p>

### Metadata

<details>
<summary>⚙️ <b>Track numbers from metadata</b> — inside albums</summary>
<div>
<p></p>

It applies whatever the sort is: if sorted by file name - the numbers won't be in order.

If no track numbers are specified for the songs on the album, the stock numbers are used instead.

If track numbers are specified for only some of the songs, the songs without numbers will be moved to the bottom, and a "#" will appear in place of their track numbers.

</div>
</details>

<details>
<summary>⚙️ <b>Split artists that are divided by commas and semicolons</b></summary>
<div>
<p></p>

    System of a Down, RZA
    System of a Down; RZA

becomes two different artists, "System of a Down" and "RZA".

To keep an artist whose name contains a comma, use a semicolon — it takes priority:

    Tyler, The Creator; Frank Ocean

becomes two different artists, "Tyler, The Creator" and "Frank Ocean".

The same can be done with commas alone by adding the artist to `/better-Y/comma_artists.txt` on the SD card:

    Tyler, The Creator, Frank Ocean

becomes two different artists, "Tyler, The Creator" and "Frank Ocean".

</div>
</details>

<details>
<summary>⚙️ <b>Split genres that are divided by commas, semicolons and slashes</b></summary>
<div>
<p></p>

    Indie Rock, Acoustic
    Indie Rock; Acoustic
    Indie Rock / Acoustic
    Indie Rock/Acoustic

becomes two different genres, "Indie Rock" and "Acoustic".

</div>
</details>

<p>&#9679;&ensp;⚙️ <b>Song titles from metadata</b> — instead of file names</p>
<details>
<summary><b>External covers support</b> — <code>cover.*</code> and <code>folder.*</code></summary>
<div>
<p></p>

`cover.jpg` applies to every song with no embedded cover in that particular folder where it sits.

`folder.jpg` applies to every song with no embedded cover in that particular folder where it sits **AND** every folder inside of that folder.

Both come in `.jpg`, `.jpeg` and `.png`. Embedded cover > `cover.jpg` > `folder.jpg`, and the nearer
folder always wins. For example:

You can put `folder.jpg` into `/Eminem/` and every song without an embedded cover in that directory
will be using it. You can put `cover.jpg` into `/Eminem/Albums/The Eminem Show/` and it will override
the effect of `folder.jpg`. Meanwhile, songs with embedded covers ignore both of them and use their
own cover.

For the album's thumbnails the order is the other way round — `folder.*` → `cover.*` → the
embedded picture — because a `folder.jpg` was put there to stand for the whole album, while an
embedded cover belongs to one song. "Set as album thumbnail" overrides all of it.

</div>
</details>

<details>
<summary><b>Disk numbers support</b> — divide an album into CDs or vinyl Sides</summary>
<div>
<p></p>

<table border="0" style="border-collapse: collapse; border: none; width: max-content;">
  <!-- Первая строка: Картинки и их отдельные подписи -->
  <tr style="border: none; background: transparent; vertical-align: top;">
        <!-- Первая колонка -->
    <td width="400" align="center" valign="top" style="border: none; padding: 0 15px 0 0; width: 1px;">
      <img src="./screenshots/CD_1.png" alt="Album song list divided by a CD 1 header" width="373" style="display: block; max-width: none; margin: 0 auto;">
      <div align="center" style="padding-top: 8px; font-size: 14px; line-height: 1.4; text-align: center;">
        The list of songs in an album is divided into CD1, CD2 or Side A, Side B
      </div>
    </td>
    <!-- Вторая колонка -->
    <td width="400" align="center" valign="top" style="border: none; padding: 0 0 0 15px; width: 1px;">
      <img src="./screenshots/CD_2.png" alt="Album song list where CD 1 ends and CD 2 begins" width="373" style="display: block; max-width: none; margin: 0 auto;">
      <div align="center" style="padding-top: 8px; font-size: 14px; line-height: 1.4; text-align: center;">
        You can achieve it either by splitting an album into different folders (CD1, CD2, Side A, Side B, Disk 1, Disk 2, etc.) or by using a disk number tag in the metadata
      </div>
    </td>
</table>

</div>
</details>

<p>&#9679;&ensp;<b>Album Artist metadata tag support</b> — with the Album Artists section in Music</p>

<p>&#9679;&ensp;<b>Embedded lyrics support</b> — priority: <code>.lrc</code> > embedded lyrics</p>

### Now Playing

<details>
<summary>⚙️ <b>Interactive buttons</b> — Like, Shuffle, Repeat, Lyrics, AB Loop, Queue; Bookmark, Playback speed, Sleep timer</summary>
<div>
<p></p>

<table border="0" style="border-collapse: collapse; border: none; margin: 0; width: auto;">
  <!-- ВЕРХНИЙ РЯД: ДВЕ КАРТИНКИ -->
  <tr style="border: none; background: transparent; vertical-align: top;">
    <!-- Первая колонка (без отступа слева) -->
    <td width="400" align="center" valign="top" style="border: none; padding: 0 15px 0 0; width: 1px;">
      <img src="./screenshots/interactive_buttons_1.png" alt="Now Playing with the Like, Shuffle, Repeat, Lyrics and AB Loop buttons" width="373" style="display: block; max-width: none; margin: 0;">
      <div align="center" style="padding-top: 8px; font-size: 14px; line-height: 1.4; text-align: center;">
        The set of interactive buttons changes depending on the "Top button hold" choice
      </div>
    </td>
    <!-- Вторая колонка -->
    <td width="400" align="center" valign="top" style="border: none; padding: 0 0 0 15px; width: 1px;">
      <img src="./screenshots/interactive_buttons_2.png" alt="Now Playing with the interactive buttons in theme colors" width="373" style="display: block; max-width: none; margin: 0;">
      <div align="center" style="padding-top: 8px; font-size: 14px; line-height: 1.4; text-align: center;">
        Supports Light / Dark / Theme colors
      </div>
    </td>
  </tr>

  <!-- ОТСТУП МЕЖДУ РЯДАМИ -->
  <tr style="border: none; background: transparent; height: 20px;">
    <td colspan="2" valign="top" style="border: none; padding: 0;"></td>
  </tr>

  <!-- НИЖНИЙ РЯД: ТРЕТЬЯ КАРТИНКА ПО ЦЕНТРУ ПЕРВЫХ ДВУХ -->
  <tr style="border: none; background: transparent; vertical-align: top;">
    <td colspan="2" align="center" valign="top" style="border: none; padding: 0; text-align: center;">
      <div style="display: inline-block; text-align: center;">
        <img src="./screenshots/interactive_buttons_3.png" alt="Audiobook player with the Bookmark, Playback speed and Sleep timer buttons" width="373" style="display: block; max-width: none; margin: 0 auto;">
        <div align="center" style="padding-top: 8px; font-size: 14px; line-height: 1.4; text-align: center;">
          Bookmark, Playback speed and Sleep timer are exclusive to the audiobook player
        </div>
      </div>
    </td>
  </tr>
</table>

</div>
</details>

<details>
<summary>⚙️ <b>Album cover changes</b> — they're bigger, automatic crop and fill added, broken tilt is fixed; option to disable the tilt</summary>
<div>
<p></p>

<table border="0" style="border-collapse: collapse; border: none; width: max-content;">
  <!-- Первая строка: Картинки и их отдельные подписи -->
  <tr style="border: none; background: transparent; vertical-align: top;">
        <!-- Первая колонка -->
    <td width="400" align="center" valign="top" style="border: none; padding: 0 15px 0 0; width: 1px;">
      <img src="./screenshots/cover_tilt_on.png" alt="Now Playing with the album cover tilted" width="373" style="display: block; max-width: none; margin: 0 auto;">
      <div align="center" style="padding-top: 8px; font-size: 14px; line-height: 1.4; text-align: center;">
        Cover tilt On
      </div>
    </td>
    <!-- Вторая колонка -->
    <td width="400" align="center" valign="top" style="border: none; padding: 0 0 0 15px; width: 1px;">
      <img src="./screenshots/cover_tilt_off.png" alt="Now Playing with the album cover flat" width="373" style="display: block; max-width: none; margin: 0 auto;">
      <div align="center" style="padding-top: 8px; font-size: 14px; line-height: 1.4; text-align: center;">
        Cover tilt Off
      </div>
    </td>
</table>
</div>
</details>

<details>
<summary>⚙️ <b>Customizable Now Playing screen</b> — сhange the appearance of the player on a live preview</summary>
<div>
<p></p>

- Left and right buttons switch the category, the scroll wheel picks the value, exit to save.

<p><img src="./screenshots/1.2.0/now_playing_style.png" alt="Now Playing style live preview"></p>

</div>
</details>

<details>
<summary>⚙️ <b>Show only the first artist</b> — hides everything after the first comma in the artist tag, leaving only the first artist</summary>
<div>
<p></p>

This setting has a sub-option: ⚙️ **Move hidden artists to the title**. It's available only when the main setting is turned on.<br>
<br>
For example:

    Tree, Shelf Nunny, Lena Kuhn — People

with Move hidden artists **Off** becomes:

    Tree — People

with Move hidden artists **On** becomes:

    Tree — People (feat. Shelf Nunny, Lena Kuhn)

Very convenient: that way you can have separated artists in the Artists tab and a clean Now Playing
screen at the same time, without compromises and without editing metadata.

</div>
</details>

<details>
<summary>⚙️ <b>Show Album Artists instead of Artists</b> — the artist line shows the album artist instead of the song's own artists</summary>
<div>
<p></p>

- It works as an alternative to ⚙️ **Show only the first artist**: turning one on turns the other off.
- This setting has the following sub-options, available only when the main setting is turned on:
  - ⚙️ **Replace "Various Artists" with an artist** — on a compilation, shows the song's first artist
  - ⚙️ **Move featured artists to the title** — moves the artists hidden by "Show Album Artists instead of Artists" into the song title, after a "feat."

</div>
</details>

<p>&#9679;&ensp;⚙️ <b>Top button hold to open Lyrics / Queue / Bookmark / AB Loop</b></p>

<p>&#9679;&ensp;⚙️ <b>Long artists/albums/titles scroll</b></p>

<p>&#9679;&ensp;<b>Lyrics fix</b> — long lines no longer extend beyond the edges of the screen</p>

### Menu

<details>
<summary>⚙️ <b>Smooth scroll animations</b></summary>
<div>
<p></p>

- The selection bar slides from row to row instead of jumping, with a soft start and stop.
- At the edge of a list the selection bounces back a little instead of stopping dead.

</div>
</details>

<details>
<summary>⚙️ <b>Alphabetical scroll</b></summary>
<div>
<p></p>

<table border="0" style="border-collapse: collapse; border: none;">
  <tr style="border: none; background: transparent; vertical-align: top;">
    <!-- Первая колонка -->
    <td width="400" align="center" valign="top" style="border: none; padding: 0 15px 0 0; width: 1px;">
      <img src="./screenshots/alpha_scroll.png" alt="All songs list with the alphabetical scroll letter over it" width="373" style="display: block; max-width: none; margin: 0 auto;">
      <div align="center" style="padding-top: 8px; font-size: 14px; line-height: 1.4; text-align: center;">
        Starts after a number of wheel scrolls you choose
      </div>
    </td>
</table>

</div>
</details>

<details>
<summary>⚙️ <b>Selection follows currently playing song</b></summary>
<div>
<p></p>

When the screen is locked, and while the scroll wheel is at rest, the selection automatically follows the song currently playing

The selection switches to manual mode as soon as the scroll wheel is used. <br>
Once scrolling stops, a timer starts; after it expires, the selection moves to the currently playing song, and automatic mode resumes. <br>
Opening the context menu or MultiSelect mode resets the timer and pauses it.

When you open the list containing the currently playing song, the selection immediately moves to it. Exiting the player also sets the selection to it.

</div>
</details>

<details>
<summary>⚙️ <b>Show songs only by the selected artist inside Artists → Album</b></summary>
<div>
<p></p>

<table border="0" style="border-collapse: collapse; border: none;">
  <tr style="border: none; background: transparent; vertical-align: top;">
    <!-- Первая колонка -->
    <td width="400" align="center" valign="top" style="border: none; padding: 0 15px 0 0; width: 1px;">
      <img src="./screenshots/artist_scope_on.png" alt="Album opened from Artists showing only the selected artist's songs" width="373" style="display: block; max-width: none; margin: 0 auto;">
      <div align="center" style="padding-top: 8px; font-size: 14px; line-height: 1.4; text-align: center;">
        On, Beat Culture artist is selected
      </div>
    </td>
    <!-- Вторая колонка -->
    <td width="400" align="center" valign="top" style="border: none; padding: 0 0 0 15px; width: 1px;">
      <img src="./screenshots/artist_scope_off.png" alt="The same album showing every song on it" width="373" style="display: block; max-width: none; margin: 0 auto;">
      <div align="center" style="padding-top: 8px; font-size: 14px; line-height: 1.4; text-align: center;">
        Off, Beat Culture artist is selected
      </div>
    </td>
  </tr>
</table>
</div>
</details>

<details>
<summary>⚙️ <b>Customizable menu</b> — сhange the appearance of the menu on a live preview, hide the rows you do not use</summary>
<div>
<p></p>

- Left and right buttons switch the category, the scroll wheel picks the value, exit to save.

<p><img src="./screenshots/1.2.0/menu_style.png" alt="Menu style live preview"></p>

> [!TIP] `Margins: Default` is worth turning on with themes whose backgrounds are drawn for stock margins — bundled Melody Munchkin, for example.

</div>
</details>

<details>
<summary>⚙️ <b>Release year in album names</b></summary>
<div>
<p></p>

<img src="./screenshots/release_years.png" alt="Album list with the release year in every album name" width="373">

</div>
</details>

<details>
<summary><b>Playlists as a grid of covers</b></summary>
<div>
<p></p>

- Switch the view between List and Grid in the context menu.
- The cover for the playlist will automatically be set based on the first song you add. To manually set a cover:
  - Photos → Select an image → Set as → Playlist cover 
  - Open a playlist → Select a song with the cover you want → Set as playlist cover
- To reset the cover art, select a playlist and choose "Reset cover".
- The covers are kept on the SD card and survive a firmware update.

<p><img src="./screenshots/1.2.0/playlists_grid.png" alt="Playlists grid"></p>

</div>
</details>

<details>
<summary><b>Show albums instead of songs when opening an artist page</b></summary>
<div>
<p></p>

<table border="0" style="border-collapse: collapse; border: none; width: max-content;">
  <!-- Первая строка: Картинки и их отдельные подписи -->
  <tr style="border: none; background: transparent; vertical-align: top;">
        <!-- Первая колонка -->
    <td width="400" align="center" valign="top" style="border: none; padding: 0 15px 0 0; width: 1px;">
      <img src="./screenshots/artists_show_albums.png" alt="Artist page listing albums, with the Show all songs button on top" width="373" style="display: block; max-width: none; margin: 0 auto;">
    </td>
    <!-- Вторая колонка -->
    <td width="400" align="center" valign="top" style="border: none; padding: 0 0 0 15px; width: 1px;">
      <img src="./screenshots/artists_show_albums_all_songs.png" alt="Artist page listing every song instead of albums" width="373" style="display: block; max-width: none; margin: 0 auto;">
    </td>
  </tr>
  <!-- Вторая строка: Общий текст по центру -->
  <tr style="border: none; background: transparent;">
    <td colspan="2" align="center" valign="top" style="border: none; padding-top: 20px; text-align: center; font-size: 15px; line-height: 1.5;">
      You can use "Show all songs" button to replicate stock behaviour.
    </td>
  </tr>
</table>
</div>
</details>

<details>
<summary><b>"Show all songs" and "Shuffle" buttons in Folders</b></summary>
<div>
<p></p>

<table border="0" style="border-collapse: collapse; border: none;">
  <tr style="border: none; background: transparent; vertical-align: top;">
    <!-- Первая колонка -->
    <td width="400" align="center" valign="top" style="border: none; padding: 0 15px 0 0; width: 1px;">
      <img src="./screenshots/folders_show_all.png" alt="Folder holding sub-folders, with the Show all songs button on top" width="373" style="display: block; max-width: none; margin: 0 auto;">
      <div align="center" style="padding-top: 8px; font-size: 14px; line-height: 1.4; text-align: center;">
        A folder holding sub-folders gets "Show all songs"
      </div>
    </td>
    <!-- Вторая колонка -->
    <td width="400" align="center" valign="top" style="border: none; padding: 0 0 0 15px; width: 1px;">
      <img src="./screenshots/folders_shuffle.png" alt="Folder holding only songs, with the Shuffle button on top" width="373" style="display: block; max-width: none; margin: 0 auto;">
      <div align="center" style="padding-top: 8px; font-size: 14px; line-height: 1.4; text-align: center;">
        A folder holding only songs gets "Shuffle"
      </div>
    </td>
  </tr>
</table>

</div>
</details>

<details>
<summary><b>Currently playing song indicator</b></summary>
<div>
<p></p>

<table border="0" style="border-collapse: collapse; border: none; width: max-content;">
  <tr style="border: none; background: transparent; vertical-align: top;">
        <!-- Первая колонка -->
    <td width="400" align="center" valign="top" style="border: none; padding: 0 15px 0 0; width: 1px;">
      <img src="./screenshots/playing_indicator.png" alt="Song list with the currently playing track marked by an arrow" width="373" style="display: block; max-width: none; margin: 0 auto;">
    </td>
</table>

</div>
</details>

<details>
<summary><b>Option to rename your Bluetooth devices</b></summary>
<div>
<p></p>

<table border="0" style="border-collapse: collapse; border: none; width: max-content;">
  <tr style="border: none; background: transparent; vertical-align: top;">
        <!-- Первая колонка -->
    <td width="400" align="center" valign="top" style="border: none; padding: 0 15px 0 0; width: 1px;">
      <img src="./screenshots/bluetooth_rename.png" alt="Paired Bluetooth device with the Forget device and Rename device menu" width="373" style="display: block; max-width: none; margin: 0 auto;">
    </td>
</table>

</div>
</details>

<details>
<summary><b>Manual album cover selection</b></summary>
<div>
<p></p>

<table border="0" style="border-collapse: collapse; border: none; margin: 0; width: auto;">
  <!-- ВЕРХНИЙ РЯД: ДВЕ КАРТИНКИ -->
  <tr style="border: none; background: transparent; vertical-align: top;">
    <!-- Первая колонка (без отступа слева) -->
    <td width="400" align="center" valign="top" style="border: none; padding: 0 15px 0 0; width: 1px;">
      <img src="./screenshots/cover_set_1.png" alt="Album list using the CD 1 cover as the thumbnail" width="373" style="display: block; max-width: none; margin: 0;">
      <div align="center" style="padding-top: 8px; font-size: 14px; line-height: 1.4; text-align: center;">
        Thumbnail from CD1 is selected by default
      </div>
    </td>
    <!-- Вторая колонка -->
    <td width="400" align="center" valign="top" style="border: none; padding: 0 0 0 15px; width: 1px;">
      <img src="./screenshots/cover_set_2.png" alt="Context menu with the Set as album thumbnail item" width="373" style="display: block; max-width: none; margin: 0;">
      <div align="center" style="padding-top: 8px; font-size: 14px; line-height: 1.4; text-align: center;">
        Changing the thumbnail
      </div>
    </td>
  </tr>

  <!-- ОТСТУП МЕЖДУ РЯДАМИ -->
  <tr style="border: none; background: transparent; height: 20px;">
    <td colspan="2" valign="top" style="border: none; padding: 0;"></td>
  </tr>

  <!-- НИЖНИЙ РЯД: ТРЕТЬЯ И ЧЕТВЕРТАЯ КАРТИНКИ РЯДОМ -->
  <tr style="border: none; background: transparent; vertical-align: top;">
    <!-- Третья картинка -->
    <td width="400" align="center" valign="top" style="border: none; padding: 0 15px 0 0; width: 1px;">
      <img src="./screenshots/cover_set_3.png" alt="Album list using the CD 2 cover as the thumbnail" width="373" style="display: block; max-width: none; margin: 0;">
      <div align="center" style="padding-top: 8px; font-size: 14px; line-height: 1.4; text-align: center;">
        Thumbnail from CD2 is selected
      </div>
    </td>
    <!-- Четвертая картинка -->
    <td width="400" align="center" valign="top" style="border: none; padding: 0 0 0 15px; width: 1px;">
      <img src="./screenshots/cover_set_4.png" alt="Context menu with the Reset thumbnail item" width="373" style="display: block; max-width: none; margin: 0;">
      <div align="center" style="padding-top: 8px; font-size: 14px; line-height: 1.4; text-align: center;">
        Resetting to default, only visible if the thumbnail was manually set
      </div>
    </td>
  </tr>
</table>

> [!TIP] You can do the same thing in Cover Flow. The album covers set in one section will also appear in the other.

</div>
</details>

<details>
<summary><b>Library has been moved to its own section in E-books</b></summary>
<div>
<p></p>

<table border="0" style="border-collapse: collapse; border: none; width: max-content;">
  <tr style="border: none; background: transparent; vertical-align: top;">
        <!-- Первая колонка -->
    <td width="400" align="center" valign="top" style="border: none; padding: 0 15px 0 0; width: 1px;">
      <img src="./screenshots/ebook_library.png" alt="E-books section with Continue reading, Local files and Library" width="373" style="display: block; max-width: none; margin: 0 auto;">
    </td>
</table>

</div>
</details>

<p>&#9679;&ensp;<b>Optimized album cover previews</b> — no more crashes, no need to resize covers manually</p>

<p>&#9679;&ensp;<b>Big libraries support</b> — tested on 25,000 songs</p>

<p>&#9679;&ensp;<b>"Open album", "Open artist", "Open source" buttons in context menu</b></p>

<p>&#9679;&ensp;<b>"Sort by Date added"</b> — for songs within playlists</p>

<p>&#9679;&ensp;<b>"Sort by Release year"</b> — for albums</p>

<p>&#9679;&ensp;<b>Reboot button</b></p>

<p>&#9679;&ensp;<b>/Music/ and /Videos/ are opened by default in Folders</b> — instead of the SD card root</p>

<p>&#9679;&ensp;<b>Genres and Search menu rework</b> — revised to reflect the changes and align with the other sections</p>

****

## Before you install

- **Innioasis Y1, Type A and Type B only** <br>
- **If you have used any other custom firmware, a clean install is recommended**
- **You can try installing better-Y 1.2.1+ APK on the Y2 if you know how to do it. The scroll wheel and navigation should work but I'm not sure about everything else - I'd appreciate some feedback.**

## Install

- **Options A (without the "Keep my settings" checkbox during install), B and C (without step 4) write the whole firmware, `usrdata` included**: settings, playlists, likes, reading progress, bookmarks will be lost. Your files on the SD card are untouched.
- If you have stock 3.0.7 or 3.1.2 firmware installed (anything lower wasn't tested) and want to keep your `usrdata` - use Option A with "Keep my settings" box checked or Option C with step 4.

### Option A — [Updater CE](https://innioasis.app/) by Ryan Specter

Install Updater CE, then select better-Y from the Software drop down menu and select "Install" to be guided through the install process. If you have stock firmware v3.0.7 or v3.1.2 installed, check the "Keep my settings" box during installation. 

### Option B — [Official Innioasis Updater](https://www.reddit.com/r/innioasis/comments/1v9vsvj/comment/p0nfp8g/?utm_source=share&utm_medium=web3x&utm_name=web3xcss&utm_term=1&utm_content=share_button/) (`rom.zip`)

Download `rom.zip` from the Releases page, open the updater, press "Choose Package", choose the archive, press "Start Flash" and follow instructions on screen.

> [!NOTE]
> If you've ever flashed a ROM using the Official Innioasis Updater, make sure there isn't a `.rom_extracted` folder next to the `rom.zip` file. Otherwise, the old files from that folder will be flashed instead of the new ones from `rom.zip`.

### Option C — SP Flash Tool (`rom.zip`)

1. Download `rom.zip` from the Releases page, extract it
2. Open the SP Flash Tool, press "choose" and locate Scatter-loading File (`MT6572_Android_scatter.txt`)
3. Make sure that "Download Only" is set
4. (Optional, if you already have stock 3.0.7 or 3.1.2 installed) Uncheck everything except for ANDROID (`system.img`)
5. Disconnect the player from the PC (if it's connected), then turn it off
6. Press Download
7. Connect the player to the PC and wait for the installation to complete

## Update

>[!NOTE]
>To move to a newer better-Y version with all of your settings, playlists, likes, reading progress and bookmarks, use one of the two options below.

### Option 1 — Updater CE

Go to [Install](#install) and follow the steps in Option A, and be sure to check the "Keep my settings" box during installation.

### Option 2 — Data backup

- Available starting with version 1.1.0.
1. Before installing a new version, use the `Data backup` button in the better-Y menu to save your data
2. Install a new version using any option you prefer from the [Install section](#install)
3. After a successful installation, use this same button to restore your settings from the saved backup

### Option 3 — adb install (`better-Y_3.1.2_<version>.apk`)

1. Download [platform-tools](https://developer.android.com/tools/releases/platform-tools) and extract the files to a folder
2. Place `better-Y_3.1.2_<version>.apk` in that same folder
3. Connect the player to your PC and open a terminal in that folder
4. Run the following command:

```
adb install -r better-Y_3.1.2_<version>.apk && adb reboot
```

If you're using PowerShell, use this one instead:
```
./adb install -r better-Y_3.1.2_<version>.apk; ./adb reboot
```

### Option 4 — SP Flash Tool (`system.img` only)

Go to [Install](#install) and follow all of the Option C steps (including 4).

>[!WARNING]
> If you have ever updated with Option 3, switching to Option 4 **deletes your user data** - your settings, playlists, likes, reading progress and bookmarks are lost. Your files on the SD card are untouched.
>
> Going the other way is OK: after updating with Option 4 you may keep updating with Option 3.

## Reporting a bug

- After a bug occurs, open "better-Y" → [Tools] → "Save diagnostic log". Create an issue, describe the bug and attach the log file. If possible, include the steps to reproduce it. 

## Building it yourself

### Step 1 — collect the inputs

- `com.innioasis.y1_3.1.2.apk` from your own device or from stock 3.1.2 firmware (`/system/app/`) —
  MD5 `C342B4A8DEAEF2700FE8EBBB2C299F5C`, 58 997 249 bytes;
- **apktool 2.11.1** exactly — a unified diff only applies to an identically decompiled tree;
- a JDK, plus `zipalign` and `apksigner` from any Android build-tools;
- the AOSP platform testkey `platform.pk8` and `platform.x509.pem`, into `build/keys/`. 
- [the stock 3.1.2 firmware archive](https://github.com/y1-community/y1-stock-rom/releases/tag/Latest-3.1.2), in `ROM/` under exactly this name:
  `y1-community_y1-stock-rom_Latest-3.1.2.zip` — the same one Updater  CE installs as clean firmware;
- a Linux userland for the image work — `python3`, `simg2img`, `debugfs` and `e2fsck`. On Windows,
  WSL covers it.

### Step 2 — build the APK

```
apktool d -f -o tree com.innioasis.y1_3.1.2.apk   # decompile the stock launcher
./build/patch.sh --apply tree                     # apply this repository onto it
./build/build.sh                                  # build, sign, verify
```

On Windows the same three steps are `patch.ps1 -Apply tree` and `build.ps1` — the two sets of
scripts do the same work in the same order. Each looks for its tools in an environment variable
first, then under `build/tools` and `build/sdk`, then on `PATH`; the comment at the top of
`build/lib.sh` names them. The finished APK lands in `build/out/`.

### Step 3 — build `rom.zip`

```
./build/rom.sh                                    # on Windows: build\rom.ps1
```

It takes the newest APK from `build/out`, puts it into the `system.img` of the community base
(`debugfs`, no mounting and no root), packs that together with the rest of the factory 3.1.2 set,
and writes `build/rom-out/rom.zip`. Every step checks itself: the launcher is read back out of the
image and compared with the APK, `e2fsck` runs over the result, and the sparse image is expanded
again and compared byte for byte with the raw one. It takes about a minute.

### Step 4 — install it

### Changing the mod's own code

The mod's own classes are written in Java, under `build/ipp-java/src`; the `.smali` in
`files/smali_classes2/` is what they compile to, and it ships with the set so that the build above
needs nothing beyond apktool and the signer. Edit the Java and there is one more step in front of
the build:

```
./build/ipp-java.sh                               # compile the Java sources into smali
./build/build.sh                                  # build, sign, verify
```

Run it **after** a first successful build, never before it: `ipp-java` compiles against stubs it
makes with dex2jar out of the newest APK in `build/out`, and a fresh clone has none — it stops with
`No APK in build/out to generate stubs from`. It also wants `d8`, `baksmali`, `dex2jar` and an
API 17 `android.jar` on top of the JDK; the comment at the top of `build/lib.sh` names the
environment variables that point at them.

## What's in this repository

The mod is a set of edits to a stock launcher. So what you get is the difference and the exact recipe to reproduce it:

| | |
|---|---|
| `files/` | code and resources, plus the stock binaries the mod replaces |
| `stock.diff` | a unified diff of the stock files |
| `delete.txt` | stock files the mod removes |
| `manifest.json` | the pinned inputs: apktool version, the factory APK's name, size and MD5 |
| `build/` | the build scripts, in PowerShell and bash alike, and the Java sources they compile |
| `build/rom-tools/` | the python that builds the boot images |
| `screenshots/` | the pictures on this page |
| `LICENSE` | MIT, and what it does and does not cover |

`./build/patch.sh --verify` (or `patch.ps1 -Verify`) proves the set is complete: it decompiles the
factory APK, applies everything here, and compares the result against the tree you actually build
from.

## License

better-Y is released under the [MIT License](LICENSE), Copyright (c) 2026 better-Y Team. That
license covers **only what was written for this project** — the code and resources added to the
launcher, and the build scripts here.

Everything else keeps its own. The Innioasis Y1 launcher and the firmware it ships with are
proprietary software of INNIOASIS; **all rights in that code belong to its authors**, this project
only modifies it, and no license of ours applies to any of it. The same goes for the third-party
libraries inside the launcher, which carry the licenses of their own authors. `LICENSE` says in
full which part is which. No affiliation with or endorsement by INNIOASIS is claimed.

The layout of the Cover Flow row follows [PictureFlow](https://github.com/ariya/pictureflow) by
Ariya Hidayat. Only the layout is taken, not the code.

**The software is provided "as is", without warranty of any kind.** Installing it means replacing
your device's system partition, and you do so at your own risk: in no event are the authors liable
for any damage, data loss or bricked hardware arising from it.