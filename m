Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798841167;
	b=M9khvOmbOtqu4R3O9Z1FQrAu+DAt/mErxnkASZqZH/a4y/Lkge7cieEMceBEoOsnVG1V
	 bBoROpLTDQcnFfIpK9+4wDg5N53WWiAUInhgaF+smmEFE5Vsj26gx0QxcPyIDw6JqmH59
	 EVP653lPX6ysHks10nFMxkKQxptScNprqzFmCTflT8IsndOYQQo8C8kGwTu12HX2mB4Xj
	 kh4MiNY+vCC1blRscuWkq9yYwxpSB0KlzEn2gKXs5M4FsoS8Oa0fujvxC1M1mS2pGVX8Q
	 xOHEI8z3JAsqkZvlZH8mLrayNSm4CeSKAoZrbiOU2nk2CnbLaI1lMiFNzNcew4n9ZtA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798841167;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=fmopvl8dFv9+obvh/JLnj/X4Xmiv443ZVpUwknLaW74=;
	b=QlfSE+9RMCRNH6xOfHvTNpN/8cxb3Xx1Z+DqtNBn2XTbJCeBhf3VPJ+ygNcCf51Nxp2p
	 fUYhiELfBK2g9uAeaUMsJ/wzU6J9bitcJ0ah3bWwMWN0ZEZKQVpALZe375dwm6kZIQSxZ
	 vpLYaSETXD3vnxYk6GLfIHhFZJPAp07me1kwJIq9r2YXmWIDq4aB7qLLo1/N5oX9+lfva
	 bgv7vTlzn76aAXij6QhDNKxcNDXjVpZ8PnunCKHBfP/6ec+nbrkDCHLbQXnS/D8zT+kDc
	 Q/OG6Ve6741Y5uJCsS0yku3OqHa7CMw4rflzc8VTdNx9p7Ph5W5Z2jU0jGInsYjqPZg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eYAXwPaW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFE13606A31F;
	Fri,  1 Jan 2027 22:06:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eYAXwPaW
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798841167;
	b=pStMd3WVFngHbGUrzZ9zvafNnS4ODhH77L7gm0DnLbH+911zQew0np0CqneybzN968q+
	 4nsSEh4o2PgmC0dCLbd/taQB3NLzfI5YVuLzjeNdp3XUqX+rw6DaA1DDvrKU+dH6uuDfn
	 x+Da8uRYzzl+qxbfnRF/cx1WKbe4Z3e+VofZphsLZqE3/K6mx3CV+6VN+e47NVsiiinNJ
	 vdPbC+WfjCyZyOESHNMEkxKAl5u9vE4vSUMacoQrRmQUxJh6SZveUEXPmW4okOmeH20aD
	 HWVGiX1gOcSduZVPP1Q0h8qq5Cuu0w5wAF1EgRwiEvGsMF//kqVzXjd0i0nhSo9CQkg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798841167;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=fmopvl8dFv9+obvh/JLnj/X4Xmiv443ZVpUwknLaW74=;
	b=LPgerJD+pEGijwF0lYA7EyfHbcVRTOLFD0uF0ZxMlQfGhfxV3tErgnmXXJejw2HwCZ4J
	 KmPRaM+7Z5AfZk0dM3IOfIBREP6SoOUerRCCpccncT/ksuzKQ/DyVzXcZOgbJcuwUs/ZJ
	 p7MNwnAy+Q72+PMAHoPRSDhBUUhun37/Z4OZoSO+gRe7Gq8V4ZybZNidu6BxB92jad53b
	 bllK50HVWgS9h9TPhMdgTKhBKdFWnaNn19HN5My1WTrtCPEWIBKTInmfQrYd1+TbMH4L2
	 U7Kdj6QkpzQnQhJ5YSPsjW52lrRHrCaf09hBNop6rK+3JilCX9ST3xl5BemDX58InFA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id AFDC11F000C4;
	Fri,  1 Jan 2027 22:06:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798841167;
	bh=fmopvl8dFv9+obvh/JLnj/X4Xmiv443ZVpUwknLaW74=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=eYAXwPaWpXFWk0OdmMRMgyubmGhHCmPhDV/CkbAyWOgXP65HwXB6WUiYxW2+v8zXq
	 lioeH/W+j37u25FR0TbN92+3/ATB5Ba8Iho3HFpfhUBKjYX9avVQW9X9BfUJal+t/R
	 pWJuNyANASkKtz5Sh37zsxF3NXfa0Hnnuvy+6a2W+PV8nv4h0nZpzO+tDfhngc6R2n
	 QPVi7ba/1N9Q1mZ4DE16IaVOFwQoIZm3/x3yVGlRm3d6cI33609o44HfwutiLHf6aN
	 peDFoZEGzBFeb2c93v/HQtTaKF2/kLRd0CiuooRUm85Z/bIl0q9SJWqK8ufnEilFyX
	 bgy7sLYWhtQcA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0F1F159341;
	Fri,  1 Jan 2027 22:06:06 +0000 (UTC)
From: Anatoliy Oleinikov via B4 Relay <devnull+admin.wizle.tech@kernel.org>
Subject: [PATCH v7 0/2] watchdog: gpio: Support reset-enable GPIOs
Date: Fri, 01 Jan 2027 22:04:55 +0000
Message-Id: <20270101-gpio-wdt-enable-gpios-v7-0-9c1e3c7b6673@wizle.tech>
X-Mailing-List: linux-watchdog@vger.kernel.org
List-Id: <linux-watchdog.vger.kernel.org>
List-Post: <mailto:linux-watchdog@vger.kernel.org>
List-Help: <mailto:linux-watchdog+help@vger.kernel.org>
List-Subscribe: <mailto:linux-watchdog+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-watchdog+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-watchdog+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAcjOGsC/43OyU7DMBQF0F+pssbI89AV/4FYeHhujKqkik1Sq
 PLvOGETFEXg3bX9zruPJsOQIDfn06MZYEw59V0N6unU+NZ2F0Ap1NxQTCWhhKDLLfVoCgVBZ90
 V1pxRxJhw6onWHDd19jZATPfVfX37yfnDvYMvC7b8cDYDcoPtfLtcTbb4NvQX1MG9LO9tyqUfP
 tdiI1mcvzqMBGEknYhRiCgcDi9T+rrCc4G6Yikx0n8xtDIESwpEknrEjmFbhh0xrDIOAhbRaGu
 43zF8y4gjhldGSx48E0xawneM2DBUHTGiMsFYHA3RFJTeMXLLmCNGVkZZFpxQihrFfjHzPH8DW
 jQMt1ACAAA=
X-Change-ID: 20261211-gpio-wdt-enable-gpios-f00142c18840
To: Wim Van Sebroeck <wim@linux-watchdog.org>, 
 Guenter Roeck <linux@roeck-us.net>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Robert Marko <robert.marko@sartura.hr>
Cc: linux-watchdog@vger.kernel.org, devicetree@vger.kernel.org, 
 Bartosz Golaszewski <brgl@kernel.org>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, 
 Anatoliy Oleinikov <admin@wizle.tech>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798841164; l=5819;
 i=admin@wizle.tech; s=20261202; h=from:subject:message-id;
 bh=tqmKi8BJfF2rWdFqBXTurJbbbeVVk17PzQ939JrIzVc=;
 b=JNesIyC6KddnfF2UV27fvfBl9Ur5SR+7RoLNScJjArlB29kJaOeD453cL+NfMZMr5fVopkE6j
 P4fEUqo3FU9B+GnF1LhDdOxBGxA5N+cK5iHgwCn0EFip+Lj0jJPsUF1
X-Developer-Key: i=admin@wizle.tech; a=ed25519;
 pk=hbyYTn3b70/Mc+SQK74Eisxf7NdLpEDQYKQqi8345mA=
X-Endpoint-Received: by B4 Relay for admin@wizle.tech/20261202 with
 auth_id=1720
X-Original-From: Anatoliy Oleinikov <admin@wizle.tech>
Reply-To: admin@wizle.tech

Some boards gate the reset output of a GPIO-fed watchdog with GPIOs: the
watchdog resets the system only while those lines are asserted. They must
stay deasserted until the watchdog is fed, which rules out a gpio-hog.

This series adds reset-enable-gpios to linux,wdt-gpio. The driver asserts
them once the watchdog is fed and deasserts them before it stops. An
enable GPIO was proposed for this binding in 2015 [1], without a
follow-up.

The board that needs it is the TP-Link SG2218 switch (RTL8382M): its
TPV706 resets the board only while two active-low lines are asserted. The
OpenWrt support for the board carries these patches [2].

v4 was tested on the SG2218, on a 6.18 backport: booting, rebooting,
unbinding the driver and a kernel panic with always-running, and opening
and closing the device without it (including a 1 s timeout where only
user space feeds the watchdog).

[1] https://patchwork.ozlabs.org/patch/501465/
[2] https://github.com/openwrt/openwrt/pull/27401

Changes in v7:
- If stop() cannot deassert all reset-enable lines, leave the next feed to
  the worker of the core. The direct feed of v6 ignored the minimum
  interval between two feeds (Sashiko)
- Let stop() do nothing if the watchdog is already stopped, as the reboot
  notifier may race with closing the device (Sashiko)
- If the registration fails, deassert the reset-enable lines if they were
  asserted, and also disable a watchdog that user space has started
  (Sashiko)
- Add the Reviewed-by of Krzysztof Kozlowski to patch 1, given for v5 and
  missed in v6
- Link to v6: https://lore.kernel.org/linux-watchdog/20261229-gpio-wdt-enable-gpios-v6-0-7a3db5772973@wizle.tech/

Changes in v6:
- If stop() cannot deassert all reset-enable lines, log the error, feed
  the watchdog, set WDOG_HW_RUNNING and return 0 instead of the error.
  watchdog_stop() clears WDOG_HW_RUNNING before it calls stop(), and
  clears WDOG_ACTIVE and updates its worker only if stop() returns 0, so
  with v5 the core fed the watchdog only until its timeout expired, and
  the system was reset. Found in the review of the OpenWrt backport [2]
- Link to v5: https://lore.kernel.org/linux-watchdog/20261227-gpio-wdt-enable-gpios-v5-0-d9a0f9182e78@wizle.tech/

Changes in v5:
- Rename enable-gpios to reset-enable-gpios, as its meaning differs from
  the common enable-gpios, and drop the change to
  gpio-consumer-common.yaml (Rob Herring)
- Drop the Assisted-by trailers (Guenter Roeck)
- If start() cannot assert all reset-enable lines, deassert those already
  asserted, disable the watchdog and leave it stopped. Set WDOG_HW_RUNNING
  only in probe(), so that a failed start() does not leave it set
  (Sashiko, Guenter Roeck)
- If stop() cannot deassert all reset-enable lines, let the next ping
  assert all of them again (Sashiko, Guenter Roeck)
- Check the errors of the GPIO calls that feed the watchdog: a failed feed
  is returned from start(), ping() and probe(), does not assert the
  reset-enable lines and does not flip the saved level (Sashiko, Guenter
  Roeck)
- Disable a watchdog started in probe() if its registration fails
- Mark a watchdog taken over from the bootloader as running, once its GPIO
  is an output; otherwise ping() would skip it
- Link to v4: https://lore.kernel.org/linux-watchdog/20261215-gpio-wdt-enable-gpios-v4-0-864dc3536a14@wizle.tech/

Changes in v4:
- gpio_wdt: assert the enable lines in start(), after the first feed,
  so a watchdog that user space starts is armed even when the core does
  not ping it, as with a timeout of 1 s (Sashiko)
- gpio_wdt: keep enabling a watchdog that runs from probe on with the
  first ping of the core, as its registration may be deferred; with
  handle_boot_enabled=0 that happens when user space opens it
- gpio_wdt: track the enable state, so that pings stop driving the
  lines once they are asserted (Sashiko)
- gpio_wdt: get the enable lines as they are for an always-running
  watchdog (Sashiko)
- Tested again on the SG2218 on a 6.18 backport: with always-running,
  and with a test devicetree that leaves only user space to feed the
  watchdog, with a timeout of 1 s
- Link to v3: https://patch.msgid.link/20261213-gpio-wdt-enable-gpios-v3-0-bed05f98a94c@wizle.tech

Changes in v3:
- gpio_wdt: enable the watchdog from the pings of the core only, so not
  before the core feeds it, e.g. ahead of a deferred registration
- gpio_wdt: serialise the operations with a lock, and neither feed nor
  enable the watchdog after a stop, which the reboot notifier runs
  without the lock of the core
- gpio_wdt: keep the enable state of a watchdog taken over from the
  bootloader
- gpio_wdt: fail stop() if the enable lines cannot be deasserted
- Tested on a 6.18 backport on the SG2218, with and without
  always-running; taking over a running watchdog is build-tested only,
  6.18 has no such path
- Link to v2: https://patch.msgid.link/20261211-gpio-wdt-enable-gpios-v2-0-1062e1611115@wizle.tech

Changes in v2:
- dt-bindings: allow two enable-gpios for linux,wdt-gpio in the common
  GPIO consumer schema, which allows one, and use them in the example
- Link to v1: https://patch.msgid.link/20261211-gpio-wdt-enable-gpios-v1-0-6b5ff55f5b0d@wizle.tech

---
Anatoliy Oleinikov (2):
      dt-bindings: watchdog: gpio: Describe reset-enable GPIOs
      watchdog: gpio: Support reset-enable GPIOs

 .../bindings/watchdog/linux,wdt-gpio.yaml          |   9 ++
 drivers/watchdog/gpio_wdt.c                        | 180 +++++++++++++++++++--
 2 files changed, 173 insertions(+), 16 deletions(-)
---
base-commit: 679a863b3e2f20e25e510d628fc27b610d618517
change-id: 20261211-gpio-wdt-enable-gpios-f00142c18840

Best regards,
--  
Anatoliy Oleinikov <admin@wizle.tech>


