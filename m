Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=92.121.32.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796620346;
	b=aPXyK+x6ah/E22JYBgr6wJqykYmG7CB8FU2wbRMZQvxX8Pt01pAehK0UhksJzbVcOZle
	 C9GCkVQPLphc1q+Zb4L3KcZV/3sraUwuX6eMfFt7dbPUri3PRs7d1qsgLu8m4Wq8pdQh+
	 ncSddcJD0KpBCQJJlMBfbNHKKLBtAGZeLTbXC8kojNA4tSBBECNq37zWL2wSglGDyY3fm
	 z7oTu9lAns3nO9t2zMAwkjZB50tU8cEcImv6vAXnW05zAAP0JVrSkkizA7uLNEOTmuuzh
	 SJ1/iNYadV2Kh9lZWqlW5RqLsVPbyLqjeUjnkQQCgV/I8n5oXViSDrfKVr7fLIPZ2cg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796620346;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:Received:DKIM-Filter:
	 DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=93QojNOKXZy7FExlTStNrFEtuvLhGu6hHJks85lUl4I=;
	b=TFh+SwJM83tWosgej7Qm5EdSbDUlJXy0dspb15rt6Xdj2XEbn8YIodtP35Pm/U0fb1xX
	 bzZSXHR6chs6vMQyErJWBnOMj1DamTCq+5ge1yiXnzCBFerlG6ufaa5NhApvPvXflDE4u
	 T8N+9tkkkK2ZqliL/jN5oLFGnnK/nEZBrS8ov4LEO9tfz6WyvDGk+ZsD2HUQiK17wK3B/
	 adF/ij1oWGwmnJF68QYYaN2CXFABevfY4D4G6PDamKqzh1OSg1sKyHLjRrAG9u7vQBZbn
	 eqir1Svwqzkjq/YZ9MZArBElbzeRrTzcpGMQwVi9YpnK90/Y1cEtfTDFyeYotA1UZKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nxp.com;
	spf=pass smtp.mailfrom=nxp.com;
	dkim=pass header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=nselector2 header.b=jzrch58Q;
	arc=none smtp.remote-ip=92.121.32.55
Received: from inva130.nxp.com (inva130.nxp.com [92.121.32.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CF76606A31D;
	Mon,  7 Dec 2026 05:12:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3CF76606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=nselector2 header.b=jzrch58Q
Received: from localhost (localhost [127.0.0.1])
	by inva130.nxp.com (Postfix) with ESMTP id D070060000A8;
	Mon,  7 Dec 2026 06:12:17 +0100 (CET)
X-Virus-Scanned: amavis at nxp.com
Received: from inva130.nxp.com ([127.0.0.1])
 by localhost (inva130.nxp.com [127.0.0.1]) (amavis, port 10024) with ESMTP
 id pMeC9byiVuai; Mon,  7 Dec 2026 06:12:17 +0100 (CET)
Received: from aprdc01srsp001v.ap-rdc01.nxp.com (aprdc01srsp001v.ap-rdc01.nxp.com [165.114.16.16])
	by inva130.nxp.com (Postfix) with ESMTP id D80D760000A9;
	Mon,  7 Dec 2026 06:12:16 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 inva130.nxp.com D80D760000A9
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com;
	s=nselector2; t=1796620337;
	bh=93QojNOKXZy7FExlTStNrFEtuvLhGu6hHJks85lUl4I=;
	h=From:To:Cc:Subject:Date:From;
	b=jzrch58QOJ4xaR2+xz38IEwR1MObmOrRbJHjPGl9yZWc7todeu4XDpi3O+GpnpvMO
	 zuHArwwzTSt2TeDVDaIPttjBi97ndCl5l42VkE9VWiqwsS3h+nkYJtff0lwqbBjKq3
	 9UNC67QcbnFf8gItBHiOZdTB1AKu7/WHFRQ4WO3iYP6wfpCcy/Fedlf/GKZ27/O5da
	 TjQXZsXz6McYDk24fA2SBSCVP6Zib8m5dTBJQ/7fQ8NOJora22eBqu7++elkT1wgfv
	 uXBDVo3zY+gFUBmwHUj+gJZIzjucwarXWn99q8zf3UmNPJ+G0vp8l9Jdw0Azbopxpz
	 A5lqYpl60MStQ==
Received: from lsv031125.swis.in-blr01.nxp.com (lsv031125.swis.in-blr01.nxp.com [10.12.177.172])
	by aprdc01srsp001v.ap-rdc01.nxp.com (Postfix) with ESMTP id A075918000B6;
	Mon,  7 Dec 2026 13:12:13 +0800 (+08)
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
Subject: [PATCH v8 0/4] rtc: Add NXP PCF8525 RTC support
Date: Mon,  7 Dec 2026 10:42:05 +0530
Message-Id: <20261207051209.1600357-1-shivprakash.gupta@nxp.com>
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

This series introduces DT bindings, the core RTC driver, watchdog
support, and optional hardware-monitoring (temperature readout) via
the hwmon subsystem.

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
  rtc: pcf8525: Add temperature sensor support via hwmon

 .../devicetree/bindings/rtc/nxp,pcf8525.yaml  |   82 +
 MAINTAINERS                                   |    8 +
 drivers/rtc/Kconfig                           |   24 +
 drivers/rtc/Makefile                          |    1 +
 drivers/rtc/rtc-pcf8525.c                     | 1419 +++++++++++++++++
 5 files changed, 1534 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/rtc/nxp,pcf8525.yaml
 create mode 100644 drivers/rtc/rtc-pcf8525.c

-- 
2.34.1

