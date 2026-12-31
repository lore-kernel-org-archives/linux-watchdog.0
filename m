Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=92.121.32.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798705384;
	b=wu8EeP+P/6DwtCDi7SwwhxACFMQmgDC5ZRly7zdhwEXQgI76i9s3PmwdSQf2H8yCzg2T
	 duVa/LpwCFSIP5PYBe1ve3eCf/b6Jqyt23JPiw1zg3YMvqin2/fQ/lnp4Age3AYCCZcL2
	 UlkSQIhwdtdghuUUlwiYti7JhnvY/b5tjGiKZNkYOJ8+PWd6MUJ4WPTMUJpWu5FEED1L9
	 tZTcBNrMteLSfui9witr1jjBnpbWwjMi1+LnCfFvjXujzrF3bVAp+DEVDY4cbP34kiET7
	 vJlQ/DMuh9nNDN8R4vyXqtuvU0muGaVVi0mb0gDg+E8nC8RFfKB1Ld5oRTengg2+3nw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798705384;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:Received:DKIM-Filter:
	 DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6EVXoF6aAGlHdX8S/GAkowPDOGmsrSTyWfSATP3TL9s=;
	b=C/Wd04BX/kGVka2vUpHWgS5X9KZFH6M1YrnHnGaDmmN1N3or4KuHJVvBTplOjJNih2qO
	 y7jpZy3bhoJNuzvh8iYxxucoDRainXhk1vtZ5lcl4/SEcf9BYb8BA6wmjLSpV9Ww91HMh
	 VAQDDRX8mkTCYt8NrQs1DpAQVcLKCnWdqTWHsqxkQwLpxTRzdaK0ggvU5of8zx1H+7Vrw
	 NVLLK/NyJDcjgdIeP3oj6NcS3GSMAiwv42w3irxmzreaq638C11QjCVdSMPfGnSWTQeAj
	 +IsKIbXd/riI3i7+TRN6eOSv2v/ofzy3PzXSkewxclqwR/ZVacAPBO1Q8Ip8hWUfyJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nxp.com;
	spf=pass smtp.mailfrom=nxp.com;
	dkim=pass header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=nselector2 header.b=KEjLB257;
	arc=none smtp.remote-ip=92.121.32.54
Received: from inva129.nxp.com (inva129.nxp.com [92.121.32.54])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD56F606A31F;
	Thu, 31 Dec 2026 08:23:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD56F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=nselector2 header.b=KEjLB257
Received: from localhost (localhost [127.0.0.1])
	by inva129.nxp.com (Postfix) with ESMTP id 44D116000087;
	Thu, 31 Dec 2026 09:22:56 +0100 (CET)
X-Virus-Scanned: amavis at nxp.com
Received: from inva129.nxp.com ([127.0.0.1])
 by localhost (inva129.nxp.com [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Wj7kfEWnVEuX; Thu, 31 Dec 2026 09:22:55 +0100 (CET)
Received: from aprdc01srsp001v.ap-rdc01.nxp.com (aprdc01srsp001v.ap-rdc01.nxp.com [165.114.16.16])
	by inva129.nxp.com (Postfix) with ESMTP id 1C3B4600008E;
	Thu, 31 Dec 2026 09:22:55 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 inva129.nxp.com 1C3B4600008E
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com;
	s=nselector2; t=1798705375;
	bh=6EVXoF6aAGlHdX8S/GAkowPDOGmsrSTyWfSATP3TL9s=;
	h=From:To:Cc:Subject:Date:From;
	b=KEjLB257mmqJoSwmOytltJ0qMN8yLN3nldkboWuBTA48ZN0+hi53Zw6jstcPwnSja
	 O3LMR5bP+G1l8uU+W4d186Yv7zxwan3zPYXcd117M0hfjkVeyxCM6xxkCgqG5J7/Gb
	 Lcr6CCR0dvtjYZ6wMUx5dIOxyUB5evSCeMva4mOOKQh6RfzkZDaRtEdBkcQee8QJzC
	 s2022lb66+o9jwuTPo/+XLAkj6CsGWrJ8ooW7THXYaa+idb1kuY4NiR7u+x9QbGphs
	 KfAziYdj2XrjeaC1OFUM6jUnXGE7y4nutb7BYTE3wMYftsZfjvPgk6spFiAfuwcFS4
	 Zsi+5QeB3+jPQ==
Received: from lsv031125.swis.in-blr01.nxp.com (lsv031125.swis.in-blr01.nxp.com [10.12.177.172])
	by aprdc01srsp001v.ap-rdc01.nxp.com (Postfix) with ESMTP id B90E218000AD;
	Thu, 31 Dec 2026 16:22:51 +0800 (+08)
From: Shiv Prakash Gupta <shivprakash.gupta@nxp.com>
To: linux-kernel@vger.kernel.org,
	linux-rtc@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	linux-watchdog@vger.kernel.org,
	devicetree@vger.kernel.org,
	alexandre.belloni@bootlin.com,
	krzk+dt@kernel.org,
	robh@kernel.org,
	conor+dt@kernel.org,
	linux@roeck-us.net,
	wim@linux-watchdog.org
Cc: vikash.bansal@nxp.com,
	priyanka.jain@nxp.com,
	lakshay.piplani@nxp.com,
	Shiv Prakash Gupta <shivprakash.gupta@nxp.com>
Subject: [PATCH v10 0/4] rtc: Add NXP PCF8525 RTC support
Date: Thu, 31 Dec 2026 13:52:43 +0530
Message-Id: <20261231082247.1969688-1-shivprakash.gupta@nxp.com>
X-Mailer: git-send-email 2.34.1
X-Mailing-List: linux-watchdog@vger.kernel.org
List-Id: <linux-watchdog.vger.kernel.org>
List-Post: <mailto:linux-watchdog@vger.kernel.org>
List-Help: <mailto:linux-watchdog+help@vger.kernel.org>
List-Subscribe: <mailto:linux-watchdog+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-watchdog+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-watchdog+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The PCF8525 is an NXP I2C real-time clock using an external
32.768-kHz crystal. It provides alarms, external timestamp capture,
recording of the last calendar write, backup battery switch-over,
a hardware watchdog timer, and an on-chip temperature sensor.

The series adds the binding, RTC driver, alarm-only watchdog and
auxiliary hwmon driver. The RTC patch shares the calendar start-year
mapping with timestamp reads. SENSORS_PCF8525 selects the sensor.

Generative AI coding assistants were used during review and
cleanup: code layout, comment wording, declaration ordering and
test preparation for the RTC, watchdog and hwmon patches. All
changes were reviewed by the submitters. The series was checked
with checkpatch --strict, W=1, sparse and dt_binding_check, and the
RTC, alarm, timestamp, watchdog and backup switching functions were
tested on an i.MX93 FRDM board.

Changes in v10:
- Require interrupt-names whenever interrupts or interrupts-extended is
  present, match the interrupt count to interrupt-names, and move
  timeout-sec before nxp,xtal-type in the binding.
- Return the final status of the STOP restart retry from set_time, and
  log a failed restart.
- Read the full calendar in RTC_VL_READ so that OSF and VLF are taken
  from one consistent transfer.
- On watchdog restore, keep INTB masked until the counter has been
  reloaded and WDTF cleared, so a stale expiry does not fire on resume.
  Re-mask INTB if unmasking fails.
- Register the watchdog after the RTC device and INTA are set up.
- Restore the previous CLKOUT pin setting if watchdog initialization
  fails.
- Treat the calendar as invalid while STOP is set, and report it as
  RTC_VL_DATA_INVALID.
- Derive the weekday from the date when setting the time instead of
  using the caller supplied value.
- Select crystal model 1 when nxp,xtal-type is absent, as documented in
  the binding.
- Share the start-year mapping between calendar and timestamp reads
  and handle date ranges ending before 1970.
- Check BCD digits and reject a potentially incomplete calendar after
  a failed transfer until the next successful write or driver removal.
- Move the temperature sensor to drivers/hwmon as an auxiliary driver
  using the RTC I/O mutex. Document its sysfs interface.

Changes in v9:
- Drop the binding condition that required INTA with wakeup-source.
- Document the initial watchdog timeout-sec in the binding.
- Serialize all register accesses with one driver mutex, so that the
  chip is not accessed during the OTP refresh. Retry a failed refresh.
- Disable the regmap internal lock and debugfs, as the driver mutex
  covers every access.
- Report the oscillator stop and low voltage flags in RTC_VL_READ.
- Fix the wakeup setup for wakeup-source and I2C_CLIENT_WAKE clients,
  and do not use INTB as the RTC wake IRQ.
- Require an adapter that supports multi-byte I2C transfers long
  enough for the calendar registers.
- Propagate errors from the named INTA and INTB interrupt lookups.
- Rename timestamp1 to last_set_time and document the sysfs attributes.
- Use signed arithmetic for the timestamp start-year offset.
- Do not clear the timestamp flag on an I2C error, and report invalid
  timestamp data separately from I2C errors.
- Try to restart the clock if setting STOP fails, retry clearing STOP
  once, and keep a valid timestamp if acknowledging the timestamp flag
  fails.
- Resolve INTB only when CONFIG_WATCHDOG is enabled.
- Disable INTB across suspend and keep an active watchdog running if
  the resume fails.
- Clamp update_interval and fix its name in the Kconfig help.

Changes in v8:
- Move the allOf block in the binding after the required properties and
  before unevaluatedProperties.
- Simplify the interrupt-names schema while still allowing a single
  inta or intb entry, or both in the order inta, intb.
- Drop the start-year and wakeup-source property declarations, as both
  are already provided by rtc.yaml.
- Use unevaluatedProperties instead of additionalProperties in the
  binding.
- No functional changes to the RTC, watchdog and hwmon patches.

Changes in v7:
- Keep the INTA sources masked while stale interrupt flags are drained
  and the threaded IRQ is requested, and unmask them only after the RTC
  core has completed device registration.
- Do not report stale alarm flags to the RTC core during probe, and call
  rtc_update_irq() only when the alarm interrupt enable bit is set.
- Drop the unneeded linux/mod_devicetable.h include and rely on
  linux/i2c.h for the I2C and OF device ID definitions.
- Wait a fixed 100 ms after the OTP refresh sequence and verify the OTPR
  bit with a single read, instead of polling it every millisecond.
- Keep RTC_FEATURE_UPDATE_INTERRUPT when INTA is available so RTC_UIE
  uses the RTC core's alarm-backed timer path; clear it when no INTA
  IRQ is available.

Changes in v6:
- Set up the INTA IRQ or wakeup-only interrupt path before registering
  the RTC device, so stale interrupt state is drained and the final IRQ
  mode is established before RTC userspace interfaces are exposed.
- Treat -EOVERFLOW from the optional unnamed second interrupt lookup as
  an absent INTB, allowing Device Tree nodes with a single unnamed INTA
  interrupt to probe successfully.

Changes in v5:
- Remove the reset-source property and its example entry from the
  binding; watchdog expiry is reported through INTB as an alarm-only
  watchdog.
- Remove the quartz-load-femtofarads property, as the crystal load
  capacitance is fixed and Control_5 bit 1 is reserved. Allow a single
  named inta or intb interrupt, or both in the order inta, intb, and
  use level-low interrupts in the example.
- Reject wakeup-source in the binding when only the intb interrupt is
  described, as the wakeup line is INTA.
- Program and read back the month and year alarm fields using the
  Rev. 3.0 alarm enable bit positions, and keep the alarm interrupt
  disabled while the alarm is rewritten.
- Use one helper for the CTRL2 write-0-to-clear flags.
- Mask the unused INTA sources and drain stale TSF/AF/MSF flags before
  unmasking INTA, failing probe if the drain fails. The runtime
  handler uses the same bounded drain and no longer claims an event
  whose acknowledge failed.
- Propagate I2C errors from the Timestamp1 read; only an invalid or
  empty timestamp is acknowledged so INTA cannot stay stuck low.
- Refresh the OTP after setting the time clears the oscillator-stop
  flag, even if clearing STOP fails.
- When interrupt-names is present, do not take INTA from the first
  interrupt if only INTB is named.
- Use RTC_FEATURE_ALARM_WAKEUP_ONLY when only wakeup is wired, and do
  not repeat the wakeup setup the I2C core already did.
- Set up wakeup before registering the RTC so that wakealarm is exposed
  without a wakeup-source property.
- Apply the start-year offset to the sysfs timestamps, make timestamp1
  read-only, and clear just TSF on a timestamp0 write instead of
  issuing the CTS command.
- Rate-limit the VLF and interrupt warnings, and use devm_mutex_init(),
  guard(mutex) and the regmap bit helpers.
- Register the watchdog only when the INTB interrupt is described,
  advertise WDIOF_ALARMONLY and clear WDTF in the handler.
- Mask all INTB sources before touching watchdog state, start from a
  stopped counter with the 1/4 Hz source, clear a stale WDTF and
  switch the nINTB pin last; on start, load the counter before
  enabling WD_CD and unmasking INTB, undoing it on error.
- Keep the watchdog counter and WD_CD across suspend and only mask the
  INTB route, re-arming on resume. On teardown leave the INTB route
  intact if the watchdog is still running (nowayout).
- Clear TEMP_RD_EN to enable the digital temperature readout, and drop
  the cleanup action since the bit only gates the readout register.
- Select the closest supported update_interval instead of failing with
  -EINVAL.

Changes in v4:
- Rework timestamp handling to serialize sysfs clear and IRQ
  processing, read Timestamp1 before clearing TSF, and restore TSM
  after the CTS command.
- Correct Timestamp2 handling to report the last calendar write
  instead of treating it as a second external timestamp capture.
- Rework the INTA threaded IRQ handler to drain pending AF/MSF/TSF
  events and re-read status registers, avoiding missed events on an
  edge-triggered IRQ.
- Preserve all CTRL2 Write-0-to-Clear status flags, including WDTF,
  across register read-modify-write operations.
- Rework watchdog support to use nINTB as the watchdog output without
  a Linux watchdog IRQ or pretimeout notification; remove unsupported
  pretimeout handling and write-only watchdog-value read.
- Establish a known watchdog state at probe, clear stale WDTF before
  enabling the watchdog output, and report the hardware-achieved
  timeout.
- Fix RTC feature and time-setting handling, including
  update-interrupt capability reporting and writing the
  hundredths-of-a-second register when setting the calendar.
- Improve interrupt/wakeup and device-managed cleanup ordering so
  hardware interrupt sources are safely masked on probe failure and
  driver removal.
- Rework hwmon registration and power-management handling so the
  temperature readout is enabled before exposure to userspace and
  cleanly disabled on failure, suspend, and removal.

Changes in v3:
- patch 2: protect the Write-0-to-Clear (W0C) status flags in the
  CTRL2/CTRL3 read-modify-write cycles so concurrently asserted
  interrupt events are not silently cleared
- patch 2: replace the timestamp spinlock with a mutex and re-read
  CTRL4 under it, closing the TOCTOU race between the threaded IRQ
  handler and the sysfs timestamp store
- patch 3: configure the nINTB/CLKOUT pin (CLKOE=0) before requesting
  the watchdog IRQ to avoid a spurious interrupt storm
- patch 3: add suspend/resume PM ops to stop and re-ping the watchdog
  across system sleep
- patch 3: add WDIOF_PRETIMEOUT so the watchdog core attaches a
  pretimeout governor
- patch 3: re-mask INTA/INTB interrupts on driver unbind via devm
  cleanup actions
- patch 4: enable TEMP_RD_EN before registering the hwmon device and
  add a devm cleanup to disable it on unbind

Changes in v2:
- Fix include: use <linux/pm_wakeirq.h> instead of <pm_wakeup.h>
- Add spinlock_t ts_lock to protect ts[]/ts_valid[] from IRQ/sysfs race
- Fix W0C ordering: clear AF/TSF flags before acting on alarm/timestamp
  events
- Use dev_pm_set_wake_irq() for suspend wakeup wiring
- Clear stale WDTF before unmasking watchdog interrupt on INTB to prevent
  boot loop when battery-backed flag persists across resets
- Add watchdog_notify_pretimeout() call in INTB IRQ handler
- Set WDOG_HW_RUNNING if bootloader left watchdog running at probe time
- Register hwmon device first, then enable PCF8525_CTRL5_TEMP_RD_EN only
  after successful registration

Shiv Prakash Gupta (4):
  dt-bindings: rtc: Add NXP PCF8525 RTC
  rtc: pcf8525: Add NXP PCF8525 RTC driver
  rtc: pcf8525: Add watchdog support
  hwmon: Add NXP PCF8525 temperature sensor support

 .../ABI/testing/sysfs-class-rtc-pcf8525       |   19 +
 .../devicetree/bindings/rtc/nxp,pcf8525.yaml  |   96 +
 Documentation/hwmon/index.rst                 |    1 +
 Documentation/hwmon/pcf8525.rst               |   27 +
 MAINTAINERS                                   |   12 +
 drivers/hwmon/Kconfig                         |   12 +
 drivers/hwmon/Makefile                        |    1 +
 drivers/hwmon/pcf8525.c                       |  182 ++
 drivers/rtc/Kconfig                           |   14 +
 drivers/rtc/Makefile                          |    1 +
 drivers/rtc/interface.c                       |   41 +-
 drivers/rtc/rtc-pcf8525.c                     | 1602 +++++++++++++++++
 include/linux/platform_data/pcf8525.h         |   22 +
 include/linux/rtc.h                           |    1 +
 14 files changed, 2018 insertions(+), 13 deletions(-)
 create mode 100644 Documentation/ABI/testing/sysfs-class-rtc-pcf8525
 create mode 100644 Documentation/devicetree/bindings/rtc/nxp,pcf8525.yaml
 create mode 100644 Documentation/hwmon/pcf8525.rst
 create mode 100644 drivers/hwmon/pcf8525.c
 create mode 100644 drivers/rtc/rtc-pcf8525.c
 create mode 100644 include/linux/platform_data/pcf8525.h

-- 
2.34.1

