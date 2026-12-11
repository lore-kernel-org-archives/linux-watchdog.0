Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797009490;
	b=ZwDlKeqiwdGlN+QuUxZfBt4GrrVCwXqcutzCH2EQqnbVMJEl1RZ+6TDsrWOCkArQE1g+
	 TmiVZTJa0JZ6HBxMFmWIEBBwa7d+BLiFfjCdQ37OaiHLw7ucPQAUkATvpzmWBKw/fMUGz
	 ZDu0JKcZJ6hTypUxUZVPWGhv9sexnEPwZHsXhpjeXAa05FZEyAtxKIEydHSvtASLAnlOM
	 6SeJZdQQFGgThiNTnvBLYGRZV2j4+f4LL5F0EZCgesf77/oW/OwhYMb3ARn0VRCXNeIqo
	 VAfWgXJJ/SZoCqnaofUnOHXyHEJO8ArBD4Pn+RZpUGqclQJ50yBZN5fzEvkjidHIquQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797009490;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=1igEnvymxpA62LifVblObA6+9ZVu9K75ODKR7VytjqY=;
	b=WkNXxE4HbOwFPaP2QERChuhi1v8QwqwcDwHGWUduigHwRWCBGnR7T/VL7Div6SFsdiVk
	 EDIyGJYVKA271Z6QNwWucpwdJ25ND7kh7muIPaqaK1Ix1AgtxwxovdWs3f1FL97wKG4mQ
	 0nXwYku86UmVEtY2WrJ8qCUmv4Gm0cT3n0L3lMLS6pCXntS9bdngwNVa6PQZg5GZWTb5m
	 8QQ4hGHElVq/JpsGuC3R7ehCw7S1m7k9FP7n2+tnHAMjp7g6QZq0p8R+0Dgh2LV32wBxr
	 hfI8NOlHygxtBHZZU1dfAWyrl6rcDtmdvT4E/tK0C533uDXjAVfyR6BMphoJfW0fXpA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ImMpIIEx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E056606A335;
	Fri, 11 Dec 2026 17:18:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ImMpIIEx
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797009489;
	b=K+eqDhu4CD0n35yc1eZNMutD3tfz7QSzQm+JZYN/2xpwckCYK8X7xp2ZMqFY4DirrMc0
	 uUeSumOB3leVnApBx0MCV9ihuZCMegXSMKao8E2xxT4OiacX3SMwEjLokl6TY+5rsgtl5
	 TjkMoiLvdLZmRCjpHwLp2P4GdJWZumR/I+e7gIBzSXBLGdQCzAXfP3MmeeXqiIyAJHGhy
	 Uj0AOsRC96rPBPrnQhtNSHGBpMFEIroBbV6Ftt5flm6+lRKSda8iLkF3DMpt3irnY+kXp
	 LwnRbsLldDpZG1ptaq5XNTpc/iVECr21N+mMVJb5qjlcQbW/oIubZuMv96FcuEsdATA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797009489;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=1igEnvymxpA62LifVblObA6+9ZVu9K75ODKR7VytjqY=;
	b=uWdqwxJeuV6Y6icbuMLzzKQ8lDATEMSQ7MBoqATDkOvkq4k6dWFaLrhsk7JpTGKQmImB
	 T/dkj8sfKXjDK6mjK28UNZut82R8ynI9g8E4AZwP2Juua7ARA3r1hC+dwFgp/OAVbVnLm
	 OS+z84e36HJGblu0YzJRljCNjVQZFn3I9uS/ZIXVz3ESV6Q1VkYudDoDrgtPApfAzAjtR
	 LQYiI2xZut15WrTG5rxwqRLtORk/Pk1v12I+jSrdd2yaP/z5ot9Qw0FGnSCwfbSdgrYDA
	 oS71RNLTr5ofPa49ty6fZXpCZjD5dEmpcxn7it9wswvLZ4hhW/u4rq04rJtwgZ4PdsA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 1F11F1F01567;
	Fri, 11 Dec 2026 17:18:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797009489;
	bh=1igEnvymxpA62LifVblObA6+9ZVu9K75ODKR7VytjqY=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=ImMpIIExbEs0IZ7awojOqgkmwj+XCCznX9e5CfIg9nwP2DgBePsNOyFEnVgQfEOjm
	 6M/4zAySd1s3vjfgFEg0+QQYNq+rKzNOOScv3425yFAZRipaHQdp1a+K+Ucbh6gXaI
	 dtWtuLJ3L9Ov0PIQgTkBmoN1xXPcoUP6KrpEuGxyPrwjPLX/6I6yYk2sLbpX9DGI0P
	 Adntr9KbBqo6iwmVRsp70VrLgDfo4HdKJsgVtSou3sJARfwFUF8MmNBAPiTZsRSACW
	 766QHqQ0ocHyZZRM9L/wHVvTrN/MaorAkdqTsrpCPdzFwQXsrKTpSZ5sShUbUgTH8T
	 nj+3DlU6rRkvw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 705C75293E;
	Fri, 11 Dec 2026 17:18:08 +0000 (UTC)
From: Anatoliy Oleinikov via B4 Relay <devnull+admin.wizle.tech@kernel.org>
Subject: [PATCH v2 0/2] watchdog: gpio: Support enable GPIOs
Date: Fri, 11 Dec 2026 17:18:05 +0000
Message-Id: <20261211-gpio-wdt-enable-gpios-v2-0-1062e1611115@wizle.tech>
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
X-B4-Tracking: v=1; b=H4sIAE0wHGsC/4WOQQ6DIBBFr2JYdxogYkxXvUfjAnAQGoMGqNoa7
 16wB+jyzfx583cSMTiM5FbtJODiopt8Bn6piLbSDwiuz0w45Q3jjMEwuwnWPgF6qUY8OYKhlNV
 cs7atKcm3c0DjttP76H4cX+qJOhVZSSgZEVSQXtsyWmXStp8G8Lilsrcupim8z2ILK55/HRYGF
 BoljBHCCEX7++o+I14T5hfdcRxf7bohk+0AAAA=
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797009487; l=1572;
 i=admin@wizle.tech; s=20261202; h=from:subject:message-id;
 bh=yQi0zUbyEZO2uBSUqKnSTCp+jYFga1UkTcgqo319UV4=;
 b=kBOlykjNKB2jkYTAOQBxcS0s+X+NzD1it6oXXAq4JQwclc8iF+5HpqwBKqGhC04ohfIzsUVwO
 WIoxJddEzs3AGWEW0aUaCMqp7iEfUJ95QFeqskkSuGSiF2K29gR3ZU8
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

Changes in v2:
- dt-bindings: allow two enable-gpios for linux,wdt-gpio in the common
  GPIO consumer schema, which allows one, and use them in the example
- Link to v1: https://patch.msgid.link/20261211-gpio-wdt-enable-gpios-v1-0-6b5ff55f5b0d@wizle.tech

---
Anatoliy Oleinikov (2):
      dt-bindings: watchdog: gpio: Describe enable GPIOs
      watchdog: gpio: Support enable GPIOs

 .../bindings/gpio/gpio-consumer-common.yaml        | 18 +++++++++++++-
 .../bindings/watchdog/linux,wdt-gpio.yaml          |  8 ++++++
 drivers/watchdog/gpio_wdt.c                        | 29 +++++++++++++++++++++-
 3 files changed, 53 insertions(+), 2 deletions(-)
---
base-commit: e8e939d275bacdb14e0e6e4928aff8eecd782fee
change-id: 20261211-gpio-wdt-enable-gpios-f00142c18840

Best regards,
--  
Anatoliy Oleinikov <admin@wizle.tech>


