Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797153555;
	b=RfW+AI6P4+i2UH42AX0Z1GLRc2Ipe4p+ZvUK4U+6n6p37V1RED6IceVNjSLf91jwfvI8
	 8yGrVUVZnpB62bpPyGjD6cX8KKbIn0pXExRT02KtUQH/dkTYMKjPyppy+MH/qJK6/C6wL
	 nR9GcK9clJWTMqmAQFS7pZooLXjFNgWZPluwK+1E8DMOLbDVFDeI45VuujG3P3dtSZHFc
	 H8CkjV3qf0Z5aqsNw1wnfuw6MDnmRxojJ37WkVtaNcjdDWwZ0pezU30oEcHojEBuA9QT/
	 lnMex/Xji7Y0d3C7XMbNobe3+ZmX17kKNUmE1Sngo9HzbdP93iuuLlyV71qK6Rdx1PA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797153555;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=PzKFRPJLTpOeQtOzA5Awm8UfsFNiEtW++viCSFf/eVE=;
	b=BG37oYSp7nisFH2nhl5L+T9Zxgp6Bofv8DiueKUXyCO2/lJlDA6xG6RXsArj1xH9de9K
	 nuYQ9H49OQbj5oEBlllCFS3QyMSTwIsvFPWRzqkfOHJISpaqHgBpuybfZ1XMy9wek8G2E
	 NE7vIuDAzgTl2ztZ8xaJOQhZXm6W3p3ZKHY+5sGkIw7c7SpxPJVBSkBNFZ3WgqPxHnj84
	 LkKTZfbnn7w+YIY5Ow1/NGe2z3KmS2bX5GOb6Vp9gpX2SQYVz7ojlbZzLXHQ+OTKbNCP6
	 gsP7uMa9iAvwfS1FWmW2ZvXgIFc6ico8470ssaeZTzmhogUiHRYoHnvcaTPfRc+VLwA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OUZZF4th;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C09B2606A31D;
	Sun, 13 Dec 2026 09:19:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OUZZF4th
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797153555;
	b=Qck1nsp5ZN3D4zNSUhhs0b6xfex1xQ6hVhfWst1qcyt6Y+vyqxgmMNWe/SsdE2NzUVIo
	 9vOZnxr9KgyM5TFxzyVmRO7mwfuLyOZ+fHIFALbB8rM0MWVfjAsFiAUI3xSGlrjM/W7g2
	 I3jJCjDTbqdiU/m9TQjpCT4iD8BP1kBDrlogW9+dAnwCZQN6nl1TqiH6JGp0dZ0G9dvc0
	 1Bk45QhIDa8707uvXsl/4J0+J2HFnP3KD7Jm2pZAwrZij1VWAHh93wuFv+8RK91NR/q0E
	 E0aUTQK4rU3YkEkCPOsUgsUlB2mbOgXNY2pXw3cL44ifuNP1hcEdukBVxwBvS74YFuQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797153555;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=PzKFRPJLTpOeQtOzA5Awm8UfsFNiEtW++viCSFf/eVE=;
	b=z0s6zgMI3Aae7W5XEFxCxxySNouaL5Qm4e5nZ1RUcl1n4lhoL4Q/7deufzl8nkWuBGB3
	 bZpVnyZAtDmOG8avEgU9eqgV4pyuCVGB6sdyON745WFUEPvw5zj+NRCneq1DzensQ70s9
	 +jiQW4j2s033mIqjFxXAoZ+YnvtWkxZguxF8tLifESRUy6FT4RdQECYPyFCEKNdSqDdYz
	 kAYTuErUOIU2hgd7r92Xig+58j/VWGfTNZguKTn67cVWGToJ3WV1UnXXDKF87/VuR7N6q
	 oawwQHykeOe407UO31bmnbWV3abF+BiYvTU561dbdH3b5FhX6OWkYZD4k5H7Nj90NqQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 0622D1F01562;
	Sun, 13 Dec 2026 09:19:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797153555;
	bh=PzKFRPJLTpOeQtOzA5Awm8UfsFNiEtW++viCSFf/eVE=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=OUZZF4thXtRa6ULusTiut0K/8mt6fDaTs3n9DUs31Ey1qI94DWDFPHljPTexJc37C
	 LRnagZYu7dkj31itzM9lvootLtca0eb6snn2eSHg/vaf0NoYB2doGAquWd3vKfezJa
	 Kzozq/tLnRQ1ngWwWnVQYzF49DhAvOIBtjdvyLdkSfWgsTqQVcx+RJiOJF1AnoBwPi
	 Oij9x0vVyw5DR0ya33Y5fqeSA54yDL9cYucoZ68TpHrDLFKA4Hw5LKTQxFjmwXLUHk
	 mNIq+JFFm+vWsASyiw7TJBaq+BmLEcNOvh6lW7YCDIYXxk1TftLtmnmjQTBSDZEJED
	 fuE9CbZtrK6WA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5903853413;
	Sun, 13 Dec 2026 09:19:14 +0000 (UTC)
From: Anatoliy Oleinikov via B4 Relay <devnull+admin.wizle.tech@kernel.org>
Subject: [PATCH v3 0/2] (no cover subject)
Date: Sun, 13 Dec 2026 09:19:11 +0000
Message-Id: <20261213-gpio-wdt-enable-gpios-v3-0-bed05f98a94c@wizle.tech>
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
X-B4-Tracking: v=1; b=H4sIAA9jHmsC/42OTQ7CIBBGr2JYO4ZBaRpX3sO4ADq0mIYawLZqe
 nehrlzp7N78vPleLFJwFNlx82KBRhfd4DPstxtmOuVbAtdkZoKLCgUitDc3wNQkIK90TytHsJz
 jQRis6wNn+fYWyLp59Z4vH453fSWTiqxsaBUJdFDedKU1qWS6ZmjB05zKvHMxDeGxBhuxeH5lG
 BE4VFpaK6WVmjenyT172iXKL0qIUfylEVmDvBKEFeaSX5plWd54qvpbNAEAAA==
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797153553; l=2353;
 i=admin@wizle.tech; s=20261202; h=from:subject:message-id;
 bh=tY4mSgpT/fJRmY9Ot3SyuFKVO0akV+jNMFJNQlO0wg0=;
 b=iOmHAG+JrxQ0OUN+O9OTT+JRxOvgziHrD5aDN76qKs7mlRZz30sjVbyGRrMgLFEGX6w9tOuoX
 DnxBRpdbt9YASS6OXFZbE0Atcag4LtIH6+ds7Y45ngg6bFguyuuDlHc
X-Developer-Key: i=admin@wizle.tech; a=ed25519;
 pk=hbyYTn3b70/Mc+SQK74Eisxf7NdLpEDQYKQqi8345mA=
X-Endpoint-Received: by B4 Relay for admin@wizle.tech/20261202 with
 auth_id=1720
X-Original-From: Anatoliy Oleinikov <admin@wizle.tech>
Reply-To: admin@wizle.tech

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

watchdog: gpio: Support enable GPIOs

Some boards gate a GPIO-fed watchdog with enable lines: the watchdog
resets the system only while they are asserted. They must stay
deasserted until the watchdog is fed, which rules out a gpio-hog.

This series adds enable-gpios to linux,wdt-gpio. The driver asserts them
from the pings of the watchdog core and deasserts them before the
watchdog stops. An enable GPIO was proposed for this binding in 2015
[1], without a follow-up.

The board that needs it is the TP-Link SG2218 switch (RTL8382M): its
TPV706 resets the board only with two active-low lines asserted. The
OpenWrt support for the board carries these patches [2].

[1] https://patchwork.ozlabs.org/patch/501465/
[2] https://github.com/openwrt/openwrt/pull/27401

Changes in v2:
- dt-bindings: allow two enable-gpios for linux,wdt-gpio in the common
  GPIO consumer schema, which allows one, and use them in the example
- Link to v1: https://patch.msgid.link/20261211-gpio-wdt-enable-gpios-v1-0-6b5ff55f5b0d@wizle.tech

---
Anatoliy Oleinikov (2):
      dt-bindings: watchdog: gpio: Describe enable GPIOs
      watchdog: gpio: Support enable GPIOs

 .../bindings/gpio/gpio-consumer-common.yaml        | 18 ++++-
 .../bindings/watchdog/linux,wdt-gpio.yaml          |  8 +++
 drivers/watchdog/gpio_wdt.c                        | 76 +++++++++++++++++++---
 3 files changed, 93 insertions(+), 9 deletions(-)
---
base-commit: e8e939d275bacdb14e0e6e4928aff8eecd782fee
change-id: 20261211-gpio-wdt-enable-gpios-f00142c18840

Best regards,
--  
Anatoliy Oleinikov <admin@wizle.tech>


