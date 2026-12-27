Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798369464;
	b=gKRw+vPu+cUMuEx6WlzGPEgQm9J1p8/wcuWOxut1Qlqtzhfox9vWMba5sDVcE9qn1t++
	 mmizqsHmRxookg/FBlTEFI+zu7nTcRFpS1mO14vVF0u8jqKwkmjOh9uRr0X0U1yFRg7ZI
	 PEKcKocPRZfkEGT7qfU4M85AktSkN1mLnfuewcr8ENd5gVM8xXKO6FXBvKs2SIhR0h0yK
	 X0ByeRJ8PFYZH8Nf65I/Xy0dQsHRyRrq0wstM4Qklxy3+A5Anvs0/XqI/i7Em3ECKRk8O
	 wVud/L9po68e8StRcuy0a20oOypyjVApLdB2HWhYMCfiAenXslsOJ+DJgGGsn41+4IQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798369464;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=fjbBE7DgpeFmh0Pr2YllfRUkZxkhgIYa8fP8s6D66xg=;
	b=0mpLNTANQp1rTYaVHHf2ouGQEBlcypM1Xa4QllnsKtddjH9LpEQhBWescHmKCMzKs0Cs
	 PrIYNhp83TSGlLfKOWNaDctnfAqzWVwcotFXNXr/ETMF0VToMtZ1irEm2IiqUITUax/Eq
	 4nW3IzT1S7XZYcXl4856A7JmiHT1JxKEqLxNDOAF+grff0X/sjSqBHhN/5itchHUS3/jP
	 16eGqnRFNz21ve4aRPQQ1w9z5ut7bRoabDBEvDKSti2w5oZ7EOHHP4Z5DlsYL6lO5y2rr
	 tu77r/Yi1/5fcGxdmH7E3/tnNb5+92pOsQu7yJUl5F+b34aJ81bly35ebgfMSOefDrA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=esvev1lS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5873C606A31F;
	Sun, 27 Dec 2026 11:04:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=esvev1lS
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798369464;
	b=0greXVOZKf2G3X4UzwERv8dc/mBjoJXqA3Ax5l669qMd/+SJxvXVJkFUG/1xfTOAWLIa
	 WPQJ9JqW8zBVqQR6TzYmyEMtBTH5O3mf+VaV2T4IzI2ldjC+146Bx3YULdGyMDwogWKIH
	 I8lUckkIp1QT22WBdtjn0LLHV6zevODr9Q+dj1k8Fmg/FBNoL3yl4+j/tZ2ftAy0LbJCF
	 jfeEZcNi6qQcmUDXWq2dUa9WmfZnpSjq96SFJsmFxiwXfjpTz1U09Y+vbCboW1DUow3Xb
	 Ib/E9mDMcSGVjR0XLAOSGw+fdQpHZEUJku8JTEcMJt+C2xqKoU06ae11WJa63PwJuqQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798369464;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=fjbBE7DgpeFmh0Pr2YllfRUkZxkhgIYa8fP8s6D66xg=;
	b=tKwxeUSyiXwAA4hFQSidLaA596gV4A+q0ZZG7/cd98Q+AxKfdrHHBIJ6fhPPMQ2RTnpU
	 2h/U0spaHT0pyQoFzlGQ/CxMJhdA93v7X1Dsdo36DWEGK/7mRUAli8vPTpxAdpDdv9uHj
	 rgUaEpX16b7PkmpWqlSeYIMGdTXlqR1HU0eHwxjYllFodTr4lKrhFLy3CXTRidY6qDVEZ
	 I6wmeecNMEeVdr7DPccF6sZ+YL6McFZDHT+PqejKgQWjPliULVbI9p/XtfmXHMKeOp3hX
	 PjpFVimiNPAjbE8mes4OQC+3kcUVNmGO2dYfb7v0lH44FTqypxQ9kr7byzob7W6j0vQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 23E751F000D9;
	Sun, 27 Dec 2026 11:04:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798369464;
	bh=fjbBE7DgpeFmh0Pr2YllfRUkZxkhgIYa8fP8s6D66xg=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=esvev1lSfhKYkk5i09mibjo7xffKXZJPbeRY9fpMZpkiyqeLwaLUau7ycwKFfiCTq
	 TmTVDNYbL/CAkfgkw7uzRYWaEHeRbs02k5hxx4dM0tam7gwqD+K47V5Xxy3S2YTbrI
	 /BLYzc3zScHM1cWJTPMXnuQ2kQ8TFvy87TnPtucQAROC/1zKnTGOHTsQgNMm6/niUs
	 mRDdNK7tUzZOoGBze5rNTt9gk+8YDiQvTMyGA8Ag0DRRMeloQ8l2/wsh3Fny7qWI9B
	 9zv3pWbG3Z7U0sH/7lOkdEzU+RR6yM0rXlSO2KAmpAnuQPLSgP/lPP531XnRwjL0wg
	 56QSVJx4Hl8QA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6D6075805A;
	Sun, 27 Dec 2026 11:04:22 +0000 (UTC)
From: Anatoliy Oleinikov via B4 Relay <devnull+admin.wizle.tech@kernel.org>
Subject: [PATCH v5 0/2] watchdog: gpio: Support reset-enable GPIOs
Date: Sun, 27 Dec 2026 11:03:15 +0000
Message-Id: <20261227-gpio-wdt-enable-gpios-v5-0-d9a0f9182e78@wizle.tech>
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
X-B4-Tracking: v=1; b=H4sIAHPwMGsC/43Oy27DIBAF0F+JWJeK4SWnq/xHlQWPwaaK7Aion
 TTyvxfcTaooatldYM7cG8mYImbytruRhHPMcRprUC874gYz9kijr5lwxjVwANqf40QXXyiOxp5
 wy5kGxkByB10nGamz54QhXjb3/fiT86f9QFca1n5Yk5HaZEY3tKvFFDf4qacjXkp7H2IuU7pux
 WZozl8dZqCMaqtCUCooy/xhiV8nfC1YV7QSM/8XwysDTHMEDfWoB0bcM+IZIypj0TMV9p3ZS/f
 AyHtGPWNkZTotvRNKaAPyF7Ou6zc59lkOwgEAAA==
X-Change-ID: 20261211-gpio-wdt-enable-gpios-f00142c18840
To: Wim Van Sebroeck <wim@linux-watchdog.org>, 
 Guenter Roeck <linux@roeck-us.net>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Robert Marko <robert.marko@sartura.hr>
Cc: linux-watchdog@vger.kernel.org, devicetree@vger.kernel.org, 
 Bartosz Golaszewski <brgl@kernel.org>, 
 Anatoliy Oleinikov <admin@wizle.tech>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798369461; l=4555;
 i=admin@wizle.tech; s=20261202; h=from:subject:message-id;
 bh=Jb8L3vijp+MFuFa6ji5kGHYKBLBImFLm6GOc4piI0Zk=;
 b=oMvucXIFSHaHHwv8a+ZMfuJxJ2Coxl1O3UdXuj9MH3R7kOmBne3UD4jZzmSX1/TrpBDApy9RF
 doBKDgHYwOWDfOSFflo8SLqoDQmInIUyE/vRDM+kZWAEb5EGCAAUMJa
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
 drivers/watchdog/gpio_wdt.c                        | 164 +++++++++++++++++++--
 2 files changed, 157 insertions(+), 16 deletions(-)
---
base-commit: 679a863b3e2f20e25e510d628fc27b610d618517
change-id: 20261211-gpio-wdt-enable-gpios-f00142c18840

Best regards,
--  
Anatoliy Oleinikov <admin@wizle.tech>


