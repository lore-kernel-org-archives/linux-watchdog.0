Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797000541;
	b=1q28eQwniAr/Bs8empqWdwlOcyT4KqPm3Y4xLYuujcsxN2e8uTPpZRwGov+chHoU/9un
	 bDwKZ7lXSS7pRy2Gxb4IVc7F7vMDSHoGP64W9Z2pDZlp1+MJuBpGjolMnn75bnZZ5LF3t
	 Re3DkGk92hY7JQoVnLxM/uCCi8YPJ3VdjJlNxhdAIf0Vn9apwn3zPJWpnYU9qSxf2oZaD
	 4giOdO1+uVfS4FvyyCgV0Xn8V1gA8zb7xt9s16t45qV40fHDgYP2tRbcZ4H8lYMZqx8WQ
	 pOFAGdQS5OAXpV52qprEDyMDoF2kkELkB9QYRGuF3ZdaX1eW8uPK6hqn3mmYKcNMPXg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797000541;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=KjIY/mUXtTM7fCt5OKskiaF46+nSfu1T05FLjgSuWvQ=;
	b=cx0g3qt8/dYx0JRguozZedhP/4dhUvbHSODjqUPmTY/5VOjH0z6+XuyYm1XknepCWPei
	 FSGKICFjuf+VnV9ThzXaNY/pOL4SjdRovNOERaV6Dnrq7qOebnCTsPdtwQdO7XcR+mv6d
	 UvoJBjPMlu9o5YZPV7uCKZyolwGmG+BPHe8dnjKGxrp2jGOUwSiBAuP65F8rJAGrc/2dI
	 6e5U9wIegg1xAYFCh5fnKhMe6gEbVREx3BvFitUUmbY6kwbK/0FUoxmqd4sp8wESDxRzE
	 rVES1HoJU7AJ0fE/p9HeDH6y3Qa1zEt5Z7BI4sri9dZyQg8Urxnwy9xdbkzlaKD5csQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PEF8TEvh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8A3C606A325;
	Fri, 11 Dec 2026 14:49:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PEF8TEvh
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797000541;
	b=FTPrTQIWwtoY8/nNzzFct+q/kTBTl6O4gx0Ht97KITcv3i5CIkxBmpTYhMErPxHjxIgv
	 rz2oHSNBEN9WHJ234ZqdfiwBisUUqt5xokjT73rCm27JYYCDF2GAUQxPQI4zQDZMtn87H
	 CbhbMTqCXv8IwMC4bhgc0zd2MfXSgclJkynAq7NtgC8aKF8LshpGXTr5cdY5+noQ+75TL
	 XEJ9HKnaVjVHPgCG5fCITAQT05oKjsFBCHuj4czYYw0ElRZo9ltmAZm4ucX67DRzVoJpl
	 /q2ddqH1qfrRpweviUG65xXZF0zyexfwFq93+JR+wnwfjv+/GkyU6GaQt45cdY9fMPw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797000541;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=KjIY/mUXtTM7fCt5OKskiaF46+nSfu1T05FLjgSuWvQ=;
	b=efySL7/YckG3+33h133FX1jIpkDae8GM0rDK/U9Dcqvwe3sIQ3X6/9AdDxUkNw/qY35q
	 j0YEfbShiAGkg7RBHqWFj3e2BjzfypCJiK8Ud3+5LFWLnW/merZVMcxyvnIlbB6TmGe5z
	 p4PDz4rlOog5iDEhGw7dP/OwcRBPPauCvzM+MMo4uBkEuSuxxEz5vlhYvzTofuoZlNynJ
	 ByMiE9cAvEfZjFCzrx6BVAHNDDy7rImL66iB2XZQA6gxKe8DNYCx/wy0TxH1bOK+fHGND
	 4PpJ+cK6MR4tT6mlOGpJIpOaEvL82kAJ+EoFQZLsDaF2XWPE3A5sbjjsuVPap6CzkhA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C7F9C1F01562;
	Fri, 11 Dec 2026 14:49:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797000541;
	bh=KjIY/mUXtTM7fCt5OKskiaF46+nSfu1T05FLjgSuWvQ=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=PEF8TEvhUrfnnhTY4g89tlSftidCkH9Jsp3UCrWReVmamywiksdxaarebqtdvC/WZ
	 j9CvZkKq2GEVCGiCDVxT7omy37q3c7UEpCUW5nQH/R1kA2md8E/sDGUogmf0Vg4bG/
	 BGlRmHacIMmSM6Q4EI0re+LfEQbJrvs0KODwSUmgxgCNyb0zVCvVx55CNmvJGQ5SDI
	 lUe3WdrjRxv6QdtbcoV6cA5k8NiK1YOhlP+DS1Bu1mdkyuH5sIGfkMIjFxHHcdMUWK
	 QobeuYXaqNrEo5bPswi5c3VkO0kkN1DNc8WI+3//xEMRXU04B7oJbtbMN4TMFoO2i/
	 Okkc+okhKdygg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2783D5287F;
	Fri, 11 Dec 2026 14:49:00 +0000 (UTC)
From: Anatoliy Oleinikov via B4 Relay <devnull+admin.wizle.tech@kernel.org>
Subject: [PATCH 0/2] watchdog: gpio: Support enable GPIOs
Date: Fri, 11 Dec 2026 14:48:50 +0000
Message-Id: <20261211-gpio-wdt-enable-gpios-v1-0-6b5ff55f5b0d@wizle.tech>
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
X-B4-Tracking: v=1; b=H4sIAFINHGsC/yXMzQrDIBAE4FcJe+6CSiihr1J68GejlqLBtUkg5
 N2r6fEbZuYAphKJ4TEcUGiNHHNqkLcBbNDJE0bXDEqou1RSol9ixs1VpKTNhy4zzkLIUVk5TaO
 Atl0KzXG/fp+vv/lr3mRrP+sNo5nQFJ1s6NGmqw0ue0y0VzjPH1lQZfaZAAAA
X-Change-ID: 20261211-gpio-wdt-enable-gpios-f00142c18840
To: Wim Van Sebroeck <wim@linux-watchdog.org>, 
 Guenter Roeck <linux@roeck-us.net>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Robert Marko <robert.marko@sartura.hr>
Cc: linux-watchdog@vger.kernel.org, devicetree@vger.kernel.org, 
 Anatoliy Oleinikov <admin@wizle.tech>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797000539; l=1237;
 i=admin@wizle.tech; s=20261202; h=from:subject:message-id;
 bh=8uQx5NHDHyyC7ytWkHL/H2NTYsc4DeHYgY/NKXTwvek=;
 b=w2EZQDVk1HwBMqUgtRTKgINArubI9vB91uoIIV9VK53IAtXrjNT7JRZutd3Jl3PvJJEwEKdrN
 le+es6l06D7BvThR8KNASB1ex/ZRDb+Py6jtePQPHkKVYq8xGiu1TC7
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
with the first ping and deasserts them before the watchdog stops. An
enable GPIO was proposed for this binding in 2015 [1], without a
follow-up.

The board that needs it is the TP-Link SG2218 switch (RTL8382M): its
TPV706 resets the board only with two active-low lines asserted. The
OpenWrt support for the board carries these patches [2].

[1] https://patchwork.ozlabs.org/patch/501465/
[2] https://github.com/openwrt/openwrt/pull/27401

---
Anatoliy Oleinikov (2):
      dt-bindings: watchdog: gpio: Describe enable GPIOs
      watchdog: gpio: Support enable GPIOs

 .../bindings/watchdog/linux,wdt-gpio.yaml          |  7 ++++++
 drivers/watchdog/gpio_wdt.c                        | 29 +++++++++++++++++++++-
 2 files changed, 35 insertions(+), 1 deletion(-)
---
base-commit: e8e939d275bacdb14e0e6e4928aff8eecd782fee
change-id: 20261211-gpio-wdt-enable-gpios-f00142c18840

Best regards,
--  
Anatoliy Oleinikov <admin@wizle.tech>


