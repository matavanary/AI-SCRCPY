<p align="right">
  <a href="README_EN.md"><img alt="English" src="https://img.shields.io/badge/English-switch-lightgrey?style=for-the-badge"></a>
  <a href="README.md"><img alt="ไทย" src="https://img.shields.io/badge/ภาษาไทย-selected-blue?style=for-the-badge"></a>
</p>

> [!WARNING]
> **GitHub repo นี้ (<https://github.com/matavanary/AI-SCRCPY>) เป็นแหล่งที่มาอย่างเป็นทางการเพียงแหล่งเดียวของโปรเจกต์
> อย่าดาวน์โหลดรุ่นที่ปล่อยจากเว็บไซต์อื่นแบบสุ่ม แม้ชื่อจะมีคำว่า `scrcpy` ก็ตาม**

# scrcpy (v5.1)

<img src="app/data/scrcpy.svg" width="128" height="128" alt="scrcpy" align="right" />

_อ่านว่า "**scr**een **c**o**py**"_

แอปพลิเคชันนี้ทำหน้าที่สะท้อนหน้าจอ (วิดีโอและเสียง) ของอุปกรณ์ Android ที่เชื่อมต่อผ่าน USB
หรือ [TCP/IP](doc/connection.md#tcpip-wireless) และให้ควบคุมอุปกรณ์ด้วยคีย์บอร์ดและเมาส์ของคอมพิวเตอร์
ไม่ต้องใช้สิทธิ์ _root_ และไม่ต้องติดตั้งแอปบนอุปกรณ์ ทำงานได้บน _Linux_, _Windows_ และ _macOS_

[![Linux](https://img.shields.io/badge/Linux-download-orange?style=for-the-badge&logo=linux)](doc/linux.md)&nbsp;
[![Windows](https://img.shields.io/badge/Windows-download-blue?style=for-the-badge&logo=windows)](doc/windows.md)&nbsp;
[![macOS](https://img.shields.io/badge/macOS-download-brightgreen?style=for-the-badge&logo=apple)](doc/macos.md)&nbsp;

![screenshot](assets/screenshot-debian-600.jpg)

จุดเด่นของโปรเจกต์:

 - **เบา**: ทำงานแบบเนทีฟ แสดงเฉพาะหน้าจอของอุปกรณ์
 - **ประสิทธิภาพ**: 30~120fps ขึ้นกับอุปกรณ์
 - **คุณภาพ**: 1920×1080 หรือสูงกว่า
 - **หน่วงต่ำ**: [35~70ms][lowlatency]
 - **เริ่มต้นเร็ว**: ประมาณ 1 วินาทีก็แสดงภาพแรก
 - **ไม่รบกวนเครื่อง**: ไม่มีอะไรถูกติดตั้งค้างไว้บนอุปกรณ์ Android
 - **เพื่อผู้ใช้**: ไม่ต้องมีบัญชี ไม่มีโฆษณา ไม่ต้องใช้อินเทอร์เน็ต
 - **อิสระ**: เป็นซอฟต์แวร์เสรีและโอเพนซอร์ส

[lowlatency]: https://github.com/Genymobile/scrcpy/pull/646

ฟีเจอร์ต่าง ๆ ได้แก่:
 - [ส่งเสียงมาที่คอมพิวเตอร์](doc/audio.md) (Android 11+)
 - [บันทึกหน้าจอ](doc/recording.md)
 - [หน้าจอเสมือน (virtual display)](doc/virtual-display.md)
 - สะท้อนหน้าจอขณะ[ปิดหน้าจออุปกรณ์ Android](doc/device.md#turn-screen-off)
 - [คัดลอก-วาง](doc/control.md#copy-paste) ได้ทั้งสองทิศทาง
 - [ปรับคุณภาพได้](doc/video.md)
 - [สะท้อนภาพจากกล้อง](doc/camera.md) (Android 12+)
 - [ใช้เป็นเว็บแคม (V4L2)](doc/v4l2.md) (เฉพาะ Linux)
 - จำลอง[คีย์บอร์ด][hid-keyboard]และ[เมาส์][hid-mouse]จริง (HID)
 - รองรับ[เกมแพด](doc/gamepad.md)
 - [โหมด OTG](doc/otg.md)
 - และอื่น ๆ อีกมาก…

[hid-keyboard]: doc/keyboard.md#physical-keyboard-simulation
[hid-mouse]: doc/mouse.md#physical-mouse-simulation

## ข้อกำหนดเบื้องต้น

อุปกรณ์ Android ต้องใช้ API 21 ขึ้นไป (Android 5.0)

[การส่งเสียง](doc/audio.md)รองรับ API >= 30 (Android 11+)

ตรวจสอบให้แน่ใจว่าได้[เปิด USB debugging][enable-adb]บนอุปกรณ์แล้ว

[enable-adb]: https://developer.android.com/studio/debug/dev-options#enable

อุปกรณ์บางรุ่น (โดยเฉพาะ Xiaomi) อาจพบข้อผิดพลาดต่อไปนี้:

```
Injecting input events requires the caller (or the source of the instrumentation, if any) to have the INJECT_EVENTS permission.
```

กรณีนี้ต้องเปิด[ตัวเลือกเพิ่มเติม][control] `USB debugging (Security Settings)`
(เป็นคนละรายการกับ `USB debugging`) จึงจะควบคุมด้วยคีย์บอร์ดและเมาส์ได้
และต้องรีบูตอุปกรณ์หนึ่งครั้งหลังเปิดตัวเลือกนี้

[control]: https://github.com/Genymobile/scrcpy/issues/70#issuecomment-373286323

หมายเหตุ: การรัน scrcpy ใน[โหมด OTG](doc/otg.md) ไม่ต้องเปิด USB debugging


## ดาวน์โหลดแอป

 - [Linux](doc/linux.md)
 - [Windows](doc/windows.md) (อ่าน[วิธีรัน](doc/windows.md#run))
 - [macOS](doc/macos.md)


## เคล็ดลับที่ควรรู้

 - [การลดความละเอียด](doc/video.md#size)อาจช่วยเพิ่มประสิทธิภาพได้มาก
   (`scrcpy -m1024`)
 - [_คลิกขวา_](doc/mouse.md#mouse-bindings) คือปุ่ม `BACK`
 - [_คลิกกลาง_](doc/mouse.md#mouse-bindings) คือปุ่ม `HOME`
 - <kbd>Alt</kbd>+<kbd>f</kbd> สลับ[เต็มหน้าจอ](doc/window.md#fullscreen)
 - ยังมี[คีย์ลัด](doc/shortcuts.md)อื่น ๆ อีกมากมาย


## ตัวอย่างการใช้งาน

มีตัวเลือกมากมาย ซึ่ง[อธิบายไว้](#เอกสารสำหรับผู้ใช้)ในหน้าแยกต่างหาก
ต่อไปนี้เป็นตัวอย่างที่ใช้บ่อย

 - จับภาพหน้าจอด้วย H.265 (คุณภาพดีกว่า) จำกัดขนาดที่ 1920 จำกัดเฟรมเรตที่ 60fps
   ปิดเสียง และควบคุมอุปกรณ์โดยจำลองคีย์บอร์ดจริง:

    ```bash
    scrcpy --video-codec=h265 --max-size=1920 --max-fps=60 --no-audio --keyboard=uhid
    scrcpy --video-codec=h265 -m1920 --max-fps=60 --no-audio -K  # แบบย่อ
    ```

 - เปิด VLC ในหน้าจอเสมือนใหม่ (แยกจากหน้าจอของอุปกรณ์):

    ```bash
    scrcpy --new-display=1920x1080 --start-app=org.videolan.vlc
    ```

 - เปิด VLC ในหน้าจอ _flex_ ใหม่ ใช้ H.265 บิตเรต 16 Mbps
   และคงหน้าจอให้ทำงานอยู่ไม่ให้ดับ:

    ```bash
    scrcpy --new-display -x --keep-active --start-app=org.videolan.vlc --video-codec=h265 -b16M
    ```

 - บันทึกภาพจากกล้องของอุปกรณ์ด้วย H.265 ที่ 1920x1080 (และไมโครโฟน) ลงไฟล์ MP4:

    ```bash
    scrcpy --video-source=camera --video-codec=h265 --camera-size=1920x1080 --record=file.mp4
    ```

 - ใช้กล้องหน้าของอุปกรณ์เป็นเว็บแคมบนคอมพิวเตอร์ (บน Linux):

    ```bash
    scrcpy --video-source=camera --camera-size=1920x1080 --camera-facing=front --v4l2-sink=/dev/video2 --no-playback
    ```

 - ควบคุมอุปกรณ์โดยไม่สะท้อนหน้าจอ ด้วยการจำลองคีย์บอร์ดและเมาส์จริง
   (ไม่ต้องเปิด USB debugging):

    ```bash
    scrcpy --otg
    ```

 - ควบคุมอุปกรณ์ด้วยเกมแพดที่เสียบกับคอมพิวเตอร์:

    ```bash
    scrcpy --gamepad=uhid
    scrcpy -G  # แบบย่อ
    ```

## เอกสารสำหรับผู้ใช้

แอปมีฟีเจอร์และตัวเลือกการตั้งค่ามากมาย ซึ่งอธิบายไว้ในหน้าต่อไปนี้:

 - [การเชื่อมต่อ](doc/connection.md)
 - [วิดีโอ](doc/video.md)
 - [เสียง](doc/audio.md)
 - [การควบคุม](doc/control.md)
 - [คีย์บอร์ด](doc/keyboard.md)
 - [เมาส์](doc/mouse.md)
 - [เกมแพด](doc/gamepad.md)
 - [อุปกรณ์](doc/device.md)
 - [หน้าต่าง](doc/window.md)
 - [การบันทึก](doc/recording.md)
 - [หน้าจอเสมือน](doc/virtual-display.md)
 - [ทันเนล](doc/tunnels.md)
 - [OTG](doc/otg.md)
 - [กล้อง](doc/camera.md)
 - [Video4Linux](doc/v4l2.md)
 - [คีย์ลัด](doc/shortcuts.md)


## แหล่งข้อมูล

 - [FAQ](FAQ.md)
 - [คำแปลภาษาอื่น][wiki] (อาจไม่เป็นปัจจุบัน)
 - [วิธี build](doc/build.md)
 - [สำหรับนักพัฒนา](doc/develop.md)
 - [ตรวจสอบลายเซ็นของรุ่นที่ปล่อย](doc/verify-release.md)

[wiki]: https://github.com/Genymobile/scrcpy/wiki


## บทความ

- [Introducing scrcpy][article-intro]
- [Scrcpy now works wirelessly][article-tcpip]
- [Scrcpy 2.0, with audio][article-scrcpy2]

[article-intro]: https://blog.rom1v.com/2018/03/introducing-scrcpy/
[article-tcpip]: https://www.genymotion.com/blog/open-source-project-scrcpy-now-works-wirelessly/
[article-scrcpy2]: https://blog.rom1v.com/2023/03/scrcpy-2-0-with-audio/

## ติดต่อ

สามารถเปิด [issue] เพื่อแจ้งบั๊ก ขอฟีเจอร์ หรือสอบถามทั่วไปได้

หากแจ้งบั๊ก กรุณาอ่าน [FAQ](FAQ.md) ก่อน อาจพบวิธีแก้ปัญหาได้ทันที

[issue]: https://github.com/matavanary/AI-SCRCPY/issues

ช่องทางอื่น:

 - Reddit: [`r/scrcpy`](https://www.reddit.com/r/scrcpy)
 - BlueSky: [`@scrcpy.bsky.social`](https://bsky.app/profile/scrcpy.bsky.social)
 - Twitter: [`@scrcpy_app`](https://twitter.com/scrcpy_app)


## สนับสนุน

ผมคือ [@rom1v](https://github.com/rom1v) ผู้พัฒนาและดูแล _scrcpy_ ต้นฉบับ

หากคุณชอบแอปนี้ สามารถ[สนับสนุนงานโอเพนซอร์สของผม][donate]ได้ที่:
 - [GitHub Sponsors](https://github.com/sponsors/rom1v)
 - [Liberapay](https://liberapay.com/rom1v/)
 - [PayPal](https://paypal.me/rom2v)

[donate]: https://blog.rom1v.com/about/#support-my-open-source-work

## สัญญาอนุญาต (License)

    Copyright (C) 2018 Genymobile
    Copyright (C) 2018-2026 Romain Vimont

    Licensed under the Apache License, Version 2.0 (the "License");
    you may not use this file except in compliance with the License.
    You may obtain a copy of the License at

        http://www.apache.org/licenses/LICENSE-2.0

    Unless required by applicable law or agreed to in writing, software
    distributed under the License is distributed on an "AS IS" BASIS,
    WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
    See the License for the specific language governing permissions and
    limitations under the License.
