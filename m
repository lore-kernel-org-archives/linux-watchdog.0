Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797309262;
	b=drsoJZF1X08tAjsnjwj4vfyEi2jtpVRuShPPuT+gIYJXUyUgPTVdwLqcSpj5IEV396Ye
	 qtgie8t4g50fdYcxmEgyu0a3Nfk14M0QW1Y+EnL0y9lnZLzYuuNeHRCdsuxK3qfmpEUm7
	 olOzX7AJjGNpOHl1U/gLQt5koI37BlvqG5G18S7vPkC24yEGJ0+mtaCDfXIuLv0QVjtsk
	 zW0YwHmSDQrVBJtO2Byu0tHvxyp8j3aB77NRQtPdc7RBxnh9n2rg/at4OtdbvrCR5YAXb
	 n1PvlF1i/pWldzVySfdG+c3c234zMQu9QBt3M+uxSZeQMEWcPLXA9vNM7Pt+r7eEBBA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797309262;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=MFHZnapa8QAXa7tGHNsbStGAPwrml2p7aVgYO1BqxjE=;
	b=tncpjzo5fNEokX7LG3IKbQBarv/ClkL5dpPaRrSlglfMHN6nyYiF+l3kwI16dSapYI57
	 Y7olakBhMnKOknthpSdWvVPU/wL2DTMDFHjcVgQG7OVnbpr5CWMsHsZzA0rDJjoWJU5Ax
	 7+lGCymaVa+WLgD9VQS1G80aCkcGmp/p5BvFjZwgu1fSF22gkpDV7aRb/OfcisfD3dBGM
	 bDu6BJyO0Qv1cfaBlmM5aL8RxkabSJ7NPtHo9VJhyYleB525ilhfy+9QjJsScImOV30Op
	 Qxyjf9MhtLgQr5Dt/UaZ2zLbPzuwVopzetcsh5yOW7LdXTNLtNXS+2bh0lSniBpFrEA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vopm6u60;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5EA6606A31F;
	Tue, 15 Dec 2026 04:34:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vopm6u60
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797309262;
	b=DxEdOKsjFSBpuCA5RypR1RVHuHsq7JzUC6ynZluR0AyINLvh9lEt7X0FxFFxE2u1uZdX
	 cc+ltWD8OCF83fAjzWGzC7+nOXmSUL2i+kF03jEOkoB1+z3ed67XIS0YermX6wJIsF9XI
	 tfyiTTO5b2QNfAWAlsJsX2tAESpjCtODmiJSrOYsQIa4Yb6QhMKlpMRr5YX+kr0MIeS9c
	 3w4/Cuyp/EQn43caw3oByRP2enYTSBZlS/o/jpGg/3XfymERPeewMovfhYdMDkIHaM277
	 GDx5uWukDI4qrg30mHiJQflmkY2jeer9LSYTAxBkk/PWEADjKThXBXzN6nleib5tu5g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797309262;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=MFHZnapa8QAXa7tGHNsbStGAPwrml2p7aVgYO1BqxjE=;
	b=ZmU1dHF6OOfUicqsiUzp6/HqvmB3JsR1111rnhpNoZp9PHPP30IZqVPAyxmZ5TkLHLuR
	 n+A3hk0z+QSXsyQlhkuiZyCMpcyJICCygGCEc6L3s0Dcx2zH84giL/oGyTRMtQknkJoM+
	 i0pwXLi+pQpgDv/xXzd1tJn/amlkEaAJ4pAFg9umF2blsgHZsgZu6NhgsjuKskzEJu/W/
	 JrVaiL+7b1mdD1cjac86A23VPIAWDHgPa4bmCJ/Sj1mokIne6PMsWQN+ujkCEcfKNk7Y0
	 wsnEE4dHwPDD9Tk9wZB5MZgPuIRWMPKwGU/w93s2zxz+T7bfRasc0inAcBV46zUCE1g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 6083F1F00936;
	Tue, 15 Dec 2026 04:34:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797309262;
	bh=MFHZnapa8QAXa7tGHNsbStGAPwrml2p7aVgYO1BqxjE=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=Vopm6u60VNfn784mWYpJldp0UOUY0QJFThBLA9TTHPuONFltJBHM/Zxv0XJZxoc1k
	 a3htl4+PQgE1L0CuZta+e27Trq+RGA5nJVTeD3+BSuyLKV3/rcaDbaBEXvqUCqY1+5
	 M+m0uGy0EmsrSm97wJQyRTdc7Gv3GonyhwRQxE8FJ+5kdmICxu8BEguHGnTYNKPR5T
	 FvDoZDvh30h/sOZVwwyK9JzRHmulIWVPBVCXl86A/CegartXskezdbQpO7EL25s+O+
	 iTtTVKljmcS3Qmjuy4/UYUF4iniDRgU/OfI/XNgzCqAO3WCr0lfQHUmcVOn9UQqBvU
	 RcA1pKR5ZkaVQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id AB4B953F7D;
	Tue, 15 Dec 2026 04:34:20 +0000 (UTC)
From: Anatoliy Oleinikov via B4 Relay <devnull+admin.wizle.tech@kernel.org>
Subject: [PATCH v4 0/2] watchdog: gpio: Support enable GPIOs
Date: Tue, 15 Dec 2026 04:34:18 +0000
Message-Id: <20261215-gpio-wdt-enable-gpios-v4-0-864dc3536a14@wizle.tech>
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
X-B4-Tracking: v=1; b=H4sIAErDIGsC/43Oy27DIBAF0F+JWHciBhvL6ar/UXXBY7CpIhwBt
 fOQ/z3gblpVUcruAnPm3lii6Cmx192NRZp98lMooX3ZMTOqMBB4WzITXHQoEGE4+QkWm4GC0kf
 acgLHObbCYN+3nJXZUyTnz5v7/vGd05f+JJMrVn9olQh0VMGM9WpR2Yx2GiDQOdf30ac8xctWb
 MbqPOswI3DotHROSic1t2+Lvx5pn6msqCVm8S9GFAZ5Jwg7LEf+YZqfTPOIaQqjyXLpDr06tOY
 Xs67rHWBw2bl7AQAA
X-Change-ID: 20261211-gpio-wdt-enable-gpios-f00142c18840
To: Linus Walleij <linusw@kernel.org>, 
 Bartosz Golaszewski <brgl@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Wim Van Sebroeck <wim@linux-watchdog.org>, 
 Guenter Roeck <linux@roeck-us.net>, Robert Marko <robert.marko@sartura.hr>
Cc: Bartosz Golaszewski <brgl@bgdev.pl>, linux-gpio@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-watchdog@vger.kernel.org, 
 Anatoliy Oleinikov <admin@wizle.tech>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797309259; l=3183;
 i=admin@wizle.tech; s=20261202; h=from:subject:message-id;
 bh=z7J7iBiP6tDwXBzmPYJBJ/9+V5I6h4yyPYJ2vLV1w4c=;
 b=8MKyAvsUC2BnCrBwE4vJiyqe9RV5/NHDtuFdotD8VRkadjiQfXPMLbYRkuV/HHHmxjVbxqsEz
 tNo0CbvzKf/A7ZHED3kMMGNQ3GOgEvai7dDBVAoOoYMxY20l5aIrC8m
X-Developer-Key: i=admin@wizle.tech; a=ed25519;
 pk=hbyYTn3b70/Mc+SQK74Eisxf7NdLpEDQYKQqi8345mA=
X-Endpoint-Received: by B4 Relay for admin@wizle.tech/20261202 with
 auth_id=1720
X-Original-From: Anatoliy Oleinikov <admin@wizle.tech>
Reply-To: admin@wizle.tech

Some boards gate a GPIO-fed watchdog with enable lines: the watchdog
resets the system only while they are asserted. They must stay
deasserted until the watchdog is fed, which rules out a gpio-hog.

This series adds enable-gpios to linux,wdt-gpio. The driver asserts them
once the watchdog is fed and deasserts them before it stops. An enable
GPIO was proposed for this binding in 2015 [1], without a follow-up.

The board that needs it is the TP-Link SG2218 switch (RTL8382M): its
TPV706 resets the board only with two active-low lines asserted. The
OpenWrt support for the board carries these patches [2].

[1] https://patchwork.ozlabs.org/patch/501465/
[2] https://github.com/openwrt/openwrt/pull/27401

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
      dt-bindings: watchdog: gpio: Describe enable GPIOs
      watchdog: gpio: Support enable GPIOs

 .../bindings/gpio/gpio-consumer-common.yaml        | 18 +++-
 .../bindings/watchdog/linux,wdt-gpio.yaml          |  8 ++
 drivers/watchdog/gpio_wdt.c                        | 96 +++++++++++++++++++---
 3 files changed, 110 insertions(+), 12 deletions(-)
---
base-commit: e8e939d275bacdb14e0e6e4928aff8eecd782fee
change-id: 20261211-gpio-wdt-enable-gpios-f00142c18840

Best regards,
--  
Anatoliy Oleinikov <admin@wizle.tech>


