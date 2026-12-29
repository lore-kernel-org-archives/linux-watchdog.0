Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798575814;
	b=sOF7WzxH6+PcHO0djum9SmDh2P5qQn4GVzirDApWnDZVToaoJXukL77bzOC3OOD++Nt1
	 g/BlDN8uM2L3PV5M81DeaMeQVRRei++iSkMTxF9XftQM+02wNcUTpdS3TaYeojFiK5hOy
	 3UY4DRLzFmuhm7DVCvVCi4udmh+JMVDoK8peC3gxJqy3lq/DUyNXnJMMQqAvk4NxYjLJk
	 /AeA3uPPpwdfa9rkoYXhTQGcgeSN54r1qOlGGl4ExLxE6Tpg7EIBCZxOLs4YgAeJy3Dky
	 hpP+kIjYMAa4Z7uJH7rqe5ozuRzyf4GuYuULFr6u7/aXRH2SgEOzkw3nJYlO38hzaVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798575814;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=HeerUYFgHcjT+FXxA27JvG1jY99vgSOYrqxOc0lA7KA=;
	b=zxZd3lOS/cj1FXO2qyTRlb3a368bpp10v7xa2noSus2Untyy1W5niG3kkF8MBt7wI167
	 pDyR2RcWl1AOW82JleYcf6fu+z7TqgDIImKMEpCvi6EOgPOLvRd5tHsY/ZeJXhYpvZfqU
	 91kZcMMNQutvSch6i/gJiFf7weQrBw9K+pRR6l5uVZbvmrhxaUoNvHU2pkMCQWM0hGK3j
	 1X8tc2jr4RJCQRHUmffAEufUKM4bBP8Bu8OIDvZa0errbzw7xTuO9BMoNmW9XMTHe0OyL
	 WBKaMQ09vFoR9MmVgO7bqBvoP7FZhnmkd0mkbW/YDckfjkW3ERVKoATK3o4XnpLVA1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uFq7At4a;
	arc=none smtp.remote-ip=209.85.160.182
Received: from mail-qt1-f182.google.com (mail-qt1-f182.google.com [209.85.160.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B796606A6B3
	for <linux-watchdog@vger.kernel.org>; Tue, 29 Dec 2026 20:23:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B796606A6B3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uFq7At4a
Received: by mail-qt1-f182.google.com with SMTP id d75a77b69052e-560a9616537so48300801cf.3
        for <linux-watchdog@vger.kernel.org>; Tue, 29 Dec 2026 12:23:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798575813; x=1799180613; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=HeerUYFgHcjT+FXxA27JvG1jY99vgSOYrqxOc0lA7KA=;
        b=uFq7At4aQ9kFu/nrcVhKLk2Ug+9HCMj3u3J2JiwXkY0VNSOPADLnyNeRYvSJE7AsN9
         RS4BtjC6qkyIKWX4ey7IWSy0h7aQo8HSr2X6OFXjnvucgRDSjnw15cv5geW/8h368UkI
         UWVGEBC1vH6x41OTdUpHAXnTRDoKsKzSpUHAs2YJSdQh2Gbk3s4vJXukVcBSxssRpg7p
         imRfsxsFnEK1AW0FGJy6yBlbXxua/ji4vUpkkv0ceEY2P42u+ymY8Ga3HQzjE7sc+oy6
         I+XDUwQxIW3xZ0XFUhO1xRi3PVT9Dq6amrjoTjaLAV6fOPK+lD06KanOkJZj0YPNiAzZ
         Wt6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798575813; x=1799180613;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HeerUYFgHcjT+FXxA27JvG1jY99vgSOYrqxOc0lA7KA=;
        b=mcfVO6DWYHhxPlW3icBB4BtwglSgFAmE8D9mCcE2lJyJQZsZNbz8KMlE9D/6flN6Ek
         s7H+d1vQfi6a0jEcx/UsZyn2e9kFmwREwqtn2Q0BmXGUXkrK1z7xgpe1IjKwyZGd+yS3
         9MirpEQKNEdwgZZXg0ChMTXNd8gumVjKlPL+7ufmUVMEA/R+5DjNNZ9vXu0sQRlAdoXI
         dz7+rC1G0x1CTy1VJMUW+8kxurc4HjffhOImAVLr31Wg9BafPvkCYq3DruEcobY/w6Em
         X01lSMVQJdarEPBzvX7rCe5zsTe7SKMKl8CLaaIiUt7PSPdcz0/X6NOdfzAF4D6K7eXW
         dw0w==
X-Forwarded-Encrypted: i=1; AL+hErEAfFEeSjWdtuCQQVEDVIWYtDYGLOQlauGRbCCkB8xY1alxo10p0cgySZoe5pF2IgVjPI0q11FmRQFMVzpq3A==@vger.kernel.org
X-Gm-Message-State: AB4q+uHw4x1hmjdKFq7zvnX4hqvjAgh3Ows7LYMoCxfdLgFujIKsP47d
	2JmnNDUMJogSeCFg69sN69O2kq4NKPw2I2Jo8uMmROgYhXyUTCvreE54
X-Gm-Gg: AZFdTZea8p84E89wIxI2rekO/aiPSSiGLtuv6pmwJk4Zym/OJii8AJncEbJZp59MAul
	inIptk50/ES1sMd2OiWmYXyH3UnOHtguB+sH+2GefehX1Knrk1V3QLszL15Q6RX2tbktS7AKxP0
	o/pLQdWokQxjFlP+HDri0DYM9JnMmLuIUlloFH6g6YwLIm8yKcQNXiUVFj+wU8b61VTSRcrtLdZ
	wdCEhUldZvVjZGJ570lRXdSR5vmhL+g3wQK73sN+fRSNAltZ3gMQaRE1DBbX6lX3hEJ5qsLOhH2
	DOG8auVGVePwoNiwShuXBKLqtrrvpTu4iGTzFxUFnfwRlzrQolv+jS9Hlm/wBay9UeXbuvLqYqo
	UU8DzlWSBpCGt9JtG07kG8ElyNW3LdqDjFBANbJhp3IfxfRvWoNZ8d4bu1loBV4xQbM82m2Qise
	/VKRaQHYijxvDRna2e09qCl3b9DTrAptEQ7g7VzjtsbQSYxIK1/6h+q3mvu6krIvBOGyTI3EvGg
	a51rIDnTf6hWL1ogQJEbFGoU9klC14H7F6QnkUVCA9lQCBEPUrTeisT7/4PqUUR81jeW3Tq2ucZ
	0PLSF/yN1QUdvRNMQl8+zLqkh5rxBo0MAV8UVSYm6cW8Ekidcd1dn9QLrvqMTpwTeXEBRtRCO/L
	DhvZJDT3w6vw0c5R8aqdruMRgw1UbqWq+CD11hmGpFuoTyESCuEe2DTbqg5ne
X-Received: by 2002:a05:622a:38d:b0:560:3c6c:ee4f with SMTP id d75a77b69052e-5608f458d62mr390974771cf.17.1798575808343;
        Tue, 29 Dec 2026 12:23:28 -0800 (PST)
Received: from cachyos-mpg-x870e ([142.188.21.115])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5607c73cae7sm230888251cf.20.2026.12.29.12.23.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 12:23:27 -0800 (PST)
From: Trijal Saha <trijalsaha2012@gmail.com>
To: Krzysztof Kozlowski <krzk@kernel.org>,
	Peter Griffin <peter.griffin@linaro.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	Sylwester Nawrocki <s.nawrocki@samsung.com>,
	Chanwoo Choi <cw00.choi@samsung.com>
Cc: Rob Herring <robh@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	=?UTF-8?q?Andr=C3=A9=20Draszik?= <andre.draszik@linaro.org>,
	Tudor Ambarus <tudor.ambarus@linaro.org>,
	Marcus Ramberg <marcus@means.no>,
	Luka Gejak <luka.gejak@linux.dev>,
	Arjun Talekar <arjun22talekar@gmail.com>,
	Trijal Saha <trijalsaha2012@gmail.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-watchdog@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 00/12] Initial Google Tensor G3 and G4 support and Pixel 9 boards
Date: Tue, 29 Dec 2026 15:19:43 -0500
Message-ID: <20261229201955.731569-1-trijalsaha2012@gmail.com>
X-Mailer: git-send-email 2.98.0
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

This series adds the TOP, APM and MISC clocks, the PMU and the watchdogs of
Google Tensor G3 (GS301) and G4 (GS401), and the device tree for GS401 and
the five Pixel 9 boards. The GPIO banks and the keys also need the pin
controller series [1]. I will send its v2 next.

Patch 6 needs the clock fix [2], or CMU_TOP warns at boot. The clock driver
and the device tree both need the header in patch 2, so please share it in
an immutable branch if they go through separate trees.

The CPU map in patch 11 follows the three frequency groups. Can anyone
confirm the real cluster boundaries?

Testing: booted on a Pixel 9 Pro XL with v2 of [1], with [2] and with a few
patches for the serial port and storage. The reboot modes and both watchdogs
probe. I did not test the expiry of each watchdog.

Based on for-next of the Samsung SoC tree.

[1] https://lore.kernel.org/all/20261226165841.95848-1-trijalsaha2012@gmail.com/
[2] https://lore.kernel.org/all/20261229185652.1949184-1-luka.gejak@linux.dev/

Trijal Saha (12):
  dt-bindings: soc: samsung: exynos-pmu: Add gs301 and gs401
  dt-bindings: clock: Add Google gs301 and gs401 clock controllers
  dt-bindings: soc: samsung: exynos-sysreg: Add gs301 and gs401
  dt-bindings: watchdog: samsung-wdt: Add gs301 and gs401
  dt-bindings: arm: google: Add the Pixel 9 family
  clk: samsung: gs301: Add CMU_TOP support
  clk: samsung: gs301: Add CMU_APM support
  clk: samsung: gs301: Add CMU_MISC support
  soc: samsung: exynos-pmu: Add support for gs301 and gs401
  watchdog: s3c2410_wdt: Add support for gs301 and gs401
  arm64: dts: exynos: google: Add initial gs401 SoC support
  arm64: dts: exynos: google: Add initial Pixel 9 family board support

 .../devicetree/bindings/arm/google.yaml       |   22 +-
 .../bindings/clock/google,gs301-clock.yaml    |  140 +
 .../bindings/soc/samsung/exynos-pmu.yaml      |   11 +
 .../soc/samsung/samsung,exynos-sysreg.yaml    |   11 +
 .../bindings/watchdog/samsung-wdt.yaml        |   12 +-
 MAINTAINERS                                   |    3 +
 arch/arm64/boot/dts/exynos/google/Makefile    |    7 +-
 .../boot/dts/exynos/google/gs401-caiman.dts   |   50 +
 .../boot/dts/exynos/google/gs401-comet.dts    |   50 +
 .../boot/dts/exynos/google/gs401-komodo.dts   |   50 +
 .../boot/dts/exynos/google/gs401-pinctrl.dtsi |  230 ++
 .../boot/dts/exynos/google/gs401-pinctrl.h    |   18 +
 .../dts/exynos/google/gs401-pixel-common.dtsi |  126 +
 .../boot/dts/exynos/google/gs401-tegu.dts     |   30 +
 .../boot/dts/exynos/google/gs401-tokay.dts    |   40 +
 arch/arm64/boot/dts/exynos/google/gs401.dtsi  |  544 ++++
 drivers/clk/samsung/Makefile                  |    1 +
 drivers/clk/samsung/clk-exynos-arm64.h        |    2 +
 drivers/clk/samsung/clk-gs301.c               | 2794 +++++++++++++++++
 drivers/soc/samsung/exynos-pmu.c              |   15 +-
 drivers/soc/samsung/exynos-pmu.h              |    3 +
 drivers/soc/samsung/gs101-pmu.c               |    5 +
 drivers/watchdog/s3c2410_wdt.c                |   37 +-
 include/dt-bindings/clock/google,gs301.h      |  479 +++
 24 files changed, 4668 insertions(+), 12 deletions(-)
 create mode 100644 Documentation/devicetree/bindings/clock/google,gs301-clock.yaml
 create mode 100644 arch/arm64/boot/dts/exynos/google/gs401-caiman.dts
 create mode 100644 arch/arm64/boot/dts/exynos/google/gs401-comet.dts
 create mode 100644 arch/arm64/boot/dts/exynos/google/gs401-komodo.dts
 create mode 100644 arch/arm64/boot/dts/exynos/google/gs401-pinctrl.dtsi
 create mode 100644 arch/arm64/boot/dts/exynos/google/gs401-pinctrl.h
 create mode 100644 arch/arm64/boot/dts/exynos/google/gs401-pixel-common.dtsi
 create mode 100644 arch/arm64/boot/dts/exynos/google/gs401-tegu.dts
 create mode 100644 arch/arm64/boot/dts/exynos/google/gs401-tokay.dts
 create mode 100644 arch/arm64/boot/dts/exynos/google/gs401.dtsi
 create mode 100644 drivers/clk/samsung/clk-gs301.c
 create mode 100644 include/dt-bindings/clock/google,gs301.h


base-commit: ed03062e554d48f505aa231c41989e1329510a98
-- 
2.98.0

