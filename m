Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797028423;
	b=oMgvPtWBbhTqTPT5UhDRFYsPkvcvuTDr3Q7jKy9c8O+DNT4YLuIpkUzE4Ss+/hPq7yPH
	 sJs0GHWpo5yuX4ASfTVdemqYufU1wISGd8ZYf29/87tXiIMLCutlYfwbLMxVuL/rtspKz
	 VsWX49448SecYTJQAsLHSsqQ7YK79psv/OfA4zRGJ01zC24YjVJlT7nDzW51YKxEn2Vxj
	 7et4R3PBFx6xEJDjJMWYxkA42FZTN2HuvnForIWuVMJ/pW/aqGZz7TuHaoab/3JCd7szq
	 hFvykwgb8h19+z0+Bzsxr1p0Iszg4omRtSYko7JgfODMflEi+2z61gPNkoC/lTGYD7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797028423;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=kIrPHXTzOylCJz7qP/hzDartCXJypTN6d588gKlFSNQ=;
	b=oqahRlogJ5HjJdCGFnOCnORXYY39pUjbx2zhHDaoUnnOicdtAuFFYz5aCCfVZUzo90QS
	 1KjnD7vnNC5fotfVm6c54QiqJZXPxQ2tnGjoKD5cggftz0TJmE1Tn50mhcnV3m9cCv9JR
	 +5ekfUUQkGpVv00BvcumYDuA/h2Dig7HEzEYM7lTmoPEFKIdUY0LRKjXdrp9Oml1PRBSL
	 nUkC+8+PfBrkEkfJsLSZ1rhAT+fgO5zWZ+qAYtrldIf07qRySzi64a9Wupz4kuak7G4qT
	 QtET8etOPxdm/0Zn9+MwZ8wRegT/kKV59BLFYYhKkkG/jyBtJvz9HUbtJ0R/JRzz7gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RHQRMAAZ;
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C315E606A31A
	for <linux-watchdog@vger.kernel.org>; Fri, 11 Dec 2026 22:33:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C315E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RHQRMAAZ
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f47a86637fso7665685ad.1
        for <linux-watchdog@vger.kernel.org>; Fri, 11 Dec 2026 14:33:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797028422; x=1797633222; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=kIrPHXTzOylCJz7qP/hzDartCXJypTN6d588gKlFSNQ=;
        b=RHQRMAAZnLUA3L5HCgYCnqHm9O8JW+cHAqmO8mUhZPoMYxsTzGbQK7gMgjt3C5yZoR
         NYH1rl/LHINiFzzgs3IgNtAM9AmV6SQlB+tZP5lXlGs1B6EYWsne4T2Bg13dVv57YNzX
         /0HrtdQKxO3OX4JLLAiv9pTH+icmpMLzB7W50fY0sIqkiDN2z6SzcBz6/Y3yH3ev8VH4
         jjh2j4LA1tAQFtW2VoLEL4naLbRr290WrY+eMhHiqeqZpz8mpKjAjhiP35riFkx3AwI7
         yhfHr7Oldf3vbLb/cG2hvQ0mK9sKonu8M73PexPmgpFLRB2f2kx4a0avO62V/hZ/cPoo
         H6VA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797028422; x=1797633222;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kIrPHXTzOylCJz7qP/hzDartCXJypTN6d588gKlFSNQ=;
        b=ieleNX8VWHOI45uZWf2XrFsGEi7QjlJdrYb9VFOyxHfQ/P8eNgchpUX5ps1oRTWGyK
         6uHMCSV5pX3Rz6B0Kj4pGeD/tMZIdj1gJYqm8LvvwhM/b0QsVTgiDzNFpX1bpF9anWOr
         AeOsHDX5rPjJGj/7sgyaMgE0EbEwYOu4tii6fFFzSjjuo1W0PCFF+1UVYHyfGFF6dBSH
         5/4pX57kip3C8w9jvjKPHX7HrYvfxFMDMS201Eh7HmB9erbl3/1ueNNPacTttvgAH8dz
         3axx2miKtD1WZIB1SgsuktPufek7gFRWUeK20eUAOnusxtGIj15p9HN6LJPqyVkQ9lww
         xuhw==
X-Gm-Message-State: AB4q+uGIybprFUF+RFffgS6k/ttFUnU4+5q+Fc3jpo1Sr8xH5WpcmNW4
	BaUfAN+SDd+nW6zYsGtHVccxVKxUeWs26Rf+fZPG7FnHoE6LTueQpXdtxS+Fvg==
X-Gm-Gg: AZFdTZdj4j5FI8gUoTDjZwGsdkEo/Rr1kxnfIIvHPuPuFh2f35eBxaXtCoVX588Dz3a
	nR/xIzE7x4zgOzI1VbaP0tDQgbyHOz5bAnciY8rc3vJkoP2/A59y+jTet342R0FexG3FFMOloug
	Ak73zgMoNYKxiA47c+D15WiBLx4ZXNSoh7h+tVoNkGTzellKRlPYYEZsBC5kvFHRAgC9GGsykgg
	7VJCmXmtTo/315QVe88LPzDzRQiMuWxOEsCHDz1iw8SwMubW7GWD+CCsOMpBzJHqnxpnLg3sVME
	Y2+hY6i2GBFTCEb80PoJT5+2crQK+mrWHCBcZiTRlwmCyTKnQ/FK6rLg/lC5+M8DfWxlqXbDyiC
	cceIOFgbnnkysLYhRMUhMo7SCco8QRwBdA5upV4JWJ4DiEr029hcN2IE61zzAwckvPT+CgmZQfP
	IM4SM1XZt3nQJ0ZWKd9isV2rGRzZutL+0NcoFKYmaTFq9ca0J8ig8IPd1iP6r2BRRXGCnXWhkA7
	SkJbrGdRh+O2d9/5a4oYJ4bmg6s1AuyWRJeJlZpVCSngHE+JG4plSbc6/tys9WIQLi5GxABWUOk
	mxxFt9Nhwi9F3L+oWY+OK2cYXjpOLIzN6qVh81xrMm3TQKi4O+G+lLrRjw==
X-Received: by 2002:a17:902:f650:b0:2f0:a8b5:431d with SMTP id d9443c01a7336-2f49f579e91mr227105ad.21.1797028421893;
        Fri, 11 Dec 2026 14:33:41 -0800 (PST)
Received: from d.home.yangfl.dn42 ([2a09:bac5:661e:3050::4d0:31])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d9a40c9sm26709975ad.51.2026.12.11.14.33.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 14:33:41 -0800 (PST)
From: David Yang <mmyangfl@gmail.com>
To: linux-watchdog@vger.kernel.org
Cc: David Yang <mmyangfl@gmail.com>,
	Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Wei Xu <xuwei5@hisilicon.com>,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH net v3 0/4] watchdog: histb: Add HiSilicon STB watchdog driver
Date: Sat, 12 Dec 2026 06:33:21 +0800
Message-ID: <20261211223329.1541021-1-mmyangfl@gmail.com>
X-Mailer: git-send-email 2.53.0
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

The watchdog integrated on HiSilicon STB SoCs reuses the register layout
of sp805, but deviates from the standard sp805 in several ways that make
the existing sp805 driver unusable on these SoCs. Add a dedicated
platform driver to handle these SoC-specific semantics natively without
regressing generic SP805 users.

v3:
 - drop "hisilicon,histb-wdt" and corresponding descriptions in Kconfig
 - reorder node properties in DT binding
v2: https://lore.kernel.org/r/20261124012755.328774-1-mmyangfl@gmail.com
 - fix issues reported by sashiko
v1: https://lore.kernel.org/r/20261122065549.3265519-1-mmyangfl@gmail.com

David Yang (4):
  dt-bindings: watchdog: hisilicon,hi3798cv200-wdt: Add HiSilicon STB
    watchdog
  watchdog: histb: Add HiSilicon STB watchdog driver
  arm64: dts: hisilicon: hi3798cv200: Add watchdog node
  MAINTAINERS: Add HiSilicon STB drivers entry

 .../watchdog/hisilicon,hi3798cv200-wdt.yaml   |  52 +++
 MAINTAINERS                                   |   8 +
 .../arm64/boot/dts/hisilicon/hi3798cv200.dtsi |   8 +
 drivers/watchdog/Kconfig                      |   8 +
 drivers/watchdog/Makefile                     |   1 +
 drivers/watchdog/histb_wdt.c                  | 305 ++++++++++++++++++
 6 files changed, 382 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/watchdog/hisilicon,hi3798cv200-wdt.yaml
 create mode 100644 drivers/watchdog/histb_wdt.c

-- 
2.53.0

