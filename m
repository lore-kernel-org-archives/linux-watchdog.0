Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798575835;
	b=WtaRob4YPpzTc8L/CZHWAv16VcfqreE7ppINkc1dH99vvUEXZVwNHCFaOfZhW6/W1T/P
	 vZKhAM5iTICFjKiwVZ2Yhd98GbC9sSFSB2w+MVthb5IPvyzXXJyoK9OP/uExhr834PWjn
	 a2XcePZbqH8BqoaLx3J8XYaYm7FKRcjHyDomVKQ7o0JLVk/o5U7lkFlf1GD4t78nLsLVc
	 ibzZRszmc4P2xAWnbtZRIfPf9uNqitPVYt7dXyFfnlaqGCWdpDgol38l61NHCrx1X3aKu
	 sxyEMtLv8AnIjD4FD0P3yCqPpjE/saKZqcM+a59C/cykXEQm4P+uOc1tDIlUgIe1CvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798575835;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1qlaqjl/+FVqREevHXlI4ZCEGM/INruF1XpyvRrDY4Y=;
	b=RgkrPzJyLCr3imOSu5NxRygT4jaqMjSRjgO9R7hUtog/FqSd5pzSYkBpIsfjX4E3T6+V
	 iQGQr5MJf1+94usoWCOXbOvrK9R5TwyFZNdI9LwR8V4D1x0cR+QM7v2Hk/F18hXTE/mpU
	 thqYaWxupNW5bNOqSMT9DgBPGYOUTHmUQtKJwOXfbxb4hVYPZDYcyMAaQYxTlWYzRtYj8
	 uGNCAYAZTjEYLsoiZvQPsZLBXPDRC4I0ZlVrxs+VcCn8JTFBLqXF8ik1CH8Owt+KJ+1Fo
	 98XhiHMJJa5psyi2HawsBkyVzFgqjqcv0hG2WtNK/Lq4DaJRQl/RaVNB0AQbiP8GE3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="rkZ/wtMY";
	arc=none smtp.remote-ip=209.85.160.171
Received: from mail-qt1-f171.google.com (mail-qt1-f171.google.com [209.85.160.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F27A960A3826
	for <linux-watchdog@vger.kernel.org>; Tue, 29 Dec 2026 20:23:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F27A960A3826
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rkZ/wtMY
Received: by mail-qt1-f171.google.com with SMTP id d75a77b69052e-5604f82e240so93367561cf.0
        for <linux-watchdog@vger.kernel.org>; Tue, 29 Dec 2026 12:23:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798575833; x=1799180633; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1qlaqjl/+FVqREevHXlI4ZCEGM/INruF1XpyvRrDY4Y=;
        b=rkZ/wtMYq6S0HahsX2UOwilUjVlJWxQyVfH6/7QFhPcZMAuwrBem6SJy4j4QFolzOG
         iF6n89vvyq+tpYAN2m7PNpFcWIQY0n1GQhr/Y/NighBlaBMkUmx6zFqlVCcbbJuqS7UG
         RMcVdgQV9YM4qFBDP6wT20cf/7enKA6ZCUFZpyCZdRJOJjn1PJdfizYlVbn+6GCIt8nE
         U/jTijCdYyog87QRhhw8Ql4jMG2tL6pfQxLzCXjegQBmdT+aWkvbgPOfsPvOvkyJcSBr
         tvMt0CDAMUbRXZgRMW5djfS+qY4TUUvYRDiBsNDTgJoUySpMIxKpLS8r9xoqsqnpvMej
         WaLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798575833; x=1799180633;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1qlaqjl/+FVqREevHXlI4ZCEGM/INruF1XpyvRrDY4Y=;
        b=nutAFxIerdbvX/DDROgSZ3zgsXpq97M2HeHw4r2cex0DCq14aUTW+8TL3A3TzCcrRa
         vE8quuVd4IgdT0nGW3VukXdanbyFrEWAEgblF1fvgQ4me5oL8rZM558jk+b1k9/wh/H5
         Vn0KpDS/1RAXRvItDj7JhQSSWcJQaYMmlBKDKPDdpvy67iUMSh7vKWhbpvnFUmCRVdf1
         8fpGld+HZSCwFiXhxE9ZTaBhWYoylSaZK03YI0RtKAcRLihtHCnWHHBz8WrthN91uWxZ
         Rxjf49z6FtFPdwS1Lr0QZtUPjFvGSWaxEDPd2IQXosYyicizutDqTAGwtb4UJ2IEsAKJ
         5Hcw==
X-Forwarded-Encrypted: i=1; AL+hErHGM5FIked99toKLnc2U2+2c7hSlh/hArCDiU9MpYlAJbRDJiEIePKZmnFmdLtO+nBHQuuWuTNuoZtOMpOctQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uHckVTAwwLUN5jQbSqMJWYsD4k9usNvyiCljrh+ZqivFmh3vbL/
	pefkm/9TVEjU3HoYWaymxQ8ywJUXJgiuB+jCyP+c7mL8z/Fxiw0I48UY
X-Gm-Gg: AZFdTZevKlqhq1nfsm5QQ82AjdNBmx3yu42aPtw1fo79AyyNF4wUfxGMMpwJzvxSr4C
	+XwqleWNDBt+kIKTfgenYG+bb0jpITmEn1rA7/grkrXuVtY/GXHTw+sEYr2OPCriF572ZLoSOlw
	asYZ6HTT5H2/5mA2c4AhWQdO+k9pI9fUF4+6t7qo0gbAd8rnp+UpWVgXnAqKltOYgN/oV/+eVzz
	TORv7oMjNnQkPYVnYhBG2ZSlsdmusVEJ6QsWjtNtYGV9Lu57eILDLCS11N9c4nxde+kcbKI1UCv
	RInzD4bvmvbkav/LPvjSHjIcnC0Rwp1VQ0T6VOdsAekCHy5vYIgpSWx1NpCQHZBDwtnHtbASiGR
	NrnmepiYSwAo4ka3hU8x5rsk1KJihRZBom7rJkz2Os4+MtbJ+w89Waxf+1dSaji8dL5r7ZEXXPt
	byN4dW1+CYYzzrsnKHbTDGj3z8c9Fn+sI+gRqRA6z2EmFFv6ZG5Pl+Pkw5AFzBGqI4TfeQfQGkq
	hAFz8JtVblhtY6GuWBXo/mEZX9mNyoTIcq8s4nkT1kxuqhpxwO+BFMTM+WzJxtv4QSbrrex3Pek
	RQthgrF3ps0gsAS+Iykaurr7xD+zBp3Uv8kYlgR6cDwuyaQgBR94/XG/yRYMYBPsaKxfw8C0Lc8
	BYHqWF9LiPo9xyJut5Bekm979iaE9hgl2HBj/sBmec5l0EvJ67pSymYTP19up+xkm9eeHihTj8X
	P9oyYTGQ==
X-Received: by 2002:a05:622a:1391:b0:55f:5dc8:ba15 with SMTP id d75a77b69052e-5608f463295mr423635481cf.12.1798575833008;
        Tue, 29 Dec 2026 12:23:53 -0800 (PST)
Received: from cachyos-mpg-x870e ([142.188.21.115])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5607c73cae7sm230888251cf.20.2026.12.29.12.23.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 12:23:52 -0800 (PST)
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
Subject: [PATCH 11/12] arm64: dts: exynos: google: Add initial gs401 SoC support
Date: Tue, 29 Dec 2026 15:19:54 -0500
Message-ID: <20261229201955.731569-12-trijalsaha2012@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261229201955.731569-1-trijalsaha2012@gmail.com>
References: <20261229201955.731569-1-trijalsaha2012@gmail.com>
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

Add the basic device tree of Google Tensor G4 (GS401), which is found in
the Pixel 9 phones. Describe the CPUs, the interrupt controller, PMUs,
timer, clock controllers, watchdogs and the GPIO banks in the APM block.
The GPIO banks need the pin controller series for gs401. The GPIO banks,
the watchdogs and the reboot modes need gs301 support in the Exynos PMU
driver. The bootloader reads the page at 0xfd3fe000 for information about
the kernel. With only the PMU recording the reboot reason, a request to
reboot into the bootloader on a Pixel 9 Pro XL reached fastboot on a warm
reset. A cold reset booted normally.

The CPU clusters follow the three core types, which have separate clocks.
The CPU capacities come from CoreMark scores per MHz, measured on a Pixel 9
Pro XL. Two Cortex-A520 cores share one L2 cache, while each of the other
cores has its own. The cache sizes were read from the CPUs.

Co-developed-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Trijal Saha <trijalsaha2012@gmail.com>
---
 .../boot/dts/exynos/google/gs401-pinctrl.dtsi | 230 ++++++++
 .../boot/dts/exynos/google/gs401-pinctrl.h    |  18 +
 arch/arm64/boot/dts/exynos/google/gs401.dtsi  | 544 ++++++++++++++++++
 3 files changed, 792 insertions(+)
 create mode 100644 arch/arm64/boot/dts/exynos/google/gs401-pinctrl.dtsi
 create mode 100644 arch/arm64/boot/dts/exynos/google/gs401-pinctrl.h
 create mode 100644 arch/arm64/boot/dts/exynos/google/gs401.dtsi

diff --git a/arch/arm64/boot/dts/exynos/google/gs401-pinctrl.dtsi b/arch/arm64/boot/dts/exynos/google/gs401-pinctrl.dtsi
new file mode 100644
index 000000000000..9e53ba5e988d
--- /dev/null
+++ b/arch/arm64/boot/dts/exynos/google/gs401-pinctrl.dtsi
@@ -0,0 +1,230 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * GS401 SoC pin configuration device tree source
+ *
+ * Copyright 2019-2023 Google LLC
+ * Copyright 2023 Linaro Ltd <peter.griffin@linaro.org>
+ * Copyright (C) 2026 Trijal Saha <trijalsaha2012@gmail.com>
+ * Copyright (C) 2026 Luka Gejak <luka.gejak@linux.dev>
+ */
+
+&pinctrl_gpio_alive {
+	gpa0: gpa0-gpio-bank {
+		gpio-controller;
+		#gpio-cells = <2>;
+		interrupt-controller;
+		#interrupt-cells = <2>;
+		interrupts = <GIC_SPI 10 IRQ_TYPE_LEVEL_HIGH 0>,
+			     <GIC_SPI 11 IRQ_TYPE_LEVEL_HIGH 0>,
+			     <GIC_SPI 12 IRQ_TYPE_LEVEL_HIGH 0>,
+			     <GIC_SPI 13 IRQ_TYPE_LEVEL_HIGH 0>;
+	};
+
+	gpa1: gpa1-gpio-bank {
+		gpio-controller;
+		#gpio-cells = <2>;
+		interrupt-controller;
+		#interrupt-cells = <2>;
+		interrupts = <GIC_SPI 14 IRQ_TYPE_LEVEL_HIGH 0>,
+			     <GIC_SPI 15 IRQ_TYPE_LEVEL_HIGH 0>,
+			     <GIC_SPI 16 IRQ_TYPE_LEVEL_HIGH 0>,
+			     <GIC_SPI 17 IRQ_TYPE_LEVEL_HIGH 0>,
+			     <GIC_SPI 18 IRQ_TYPE_LEVEL_HIGH 0>,
+			     <GIC_SPI 19 IRQ_TYPE_LEVEL_HIGH 0>;
+	};
+
+	gpa2: gpa2-gpio-bank {
+		gpio-controller;
+		#gpio-cells = <2>;
+		interrupt-controller;
+		#interrupt-cells = <2>;
+		interrupts = <GIC_SPI 20 IRQ_TYPE_LEVEL_HIGH 0>,
+			     <GIC_SPI 21 IRQ_TYPE_LEVEL_HIGH 0>,
+			     <GIC_SPI 22 IRQ_TYPE_LEVEL_HIGH 0>,
+			     <GIC_SPI 23 IRQ_TYPE_LEVEL_HIGH 0>;
+	};
+
+	gpa3: gpa3-gpio-bank {
+		gpio-controller;
+		#gpio-cells = <2>;
+		interrupt-controller;
+		#interrupt-cells = <2>;
+		interrupts = <GIC_SPI 24 IRQ_TYPE_LEVEL_HIGH 0>,
+			     <GIC_SPI 25 IRQ_TYPE_LEVEL_HIGH 0>,
+			     <GIC_SPI 26 IRQ_TYPE_LEVEL_HIGH 0>,
+			     <GIC_SPI 27 IRQ_TYPE_LEVEL_HIGH 0>;
+	};
+
+	gpa4: gpa4-gpio-bank {
+		gpio-controller;
+		#gpio-cells = <2>;
+		interrupt-controller;
+		#interrupt-cells = <2>;
+		interrupts = <GIC_SPI 28 IRQ_TYPE_LEVEL_HIGH 0>,
+			     <GIC_SPI 29 IRQ_TYPE_LEVEL_HIGH 0>;
+	};
+
+	gpa6: gpa6-gpio-bank {
+		gpio-controller;
+		#gpio-cells = <2>;
+		interrupt-controller;
+		#interrupt-cells = <2>;
+		interrupts = <GIC_SPI 30 IRQ_TYPE_LEVEL_HIGH 0>,
+			     <GIC_SPI 31 IRQ_TYPE_LEVEL_HIGH 0>,
+			     <GIC_SPI 32 IRQ_TYPE_LEVEL_HIGH 0>,
+			     <GIC_SPI 33 IRQ_TYPE_LEVEL_HIGH 0>,
+			     <GIC_SPI 34 IRQ_TYPE_LEVEL_HIGH 0>,
+			     <GIC_SPI 35 IRQ_TYPE_LEVEL_HIGH 0>;
+	};
+
+	gpa7: gpa7-gpio-bank {
+		gpio-controller;
+		#gpio-cells = <2>;
+		interrupt-controller;
+		#interrupt-cells = <2>;
+		interrupts = <GIC_SPI 36 IRQ_TYPE_LEVEL_HIGH 0>,
+			     <GIC_SPI 37 IRQ_TYPE_LEVEL_HIGH 0>,
+			     <GIC_SPI 38 IRQ_TYPE_LEVEL_HIGH 0>,
+			     <GIC_SPI 39 IRQ_TYPE_LEVEL_HIGH 0>,
+			     <GIC_SPI 40 IRQ_TYPE_LEVEL_HIGH 0>,
+			     <GIC_SPI 41 IRQ_TYPE_LEVEL_HIGH 0>,
+			     <GIC_SPI 42 IRQ_TYPE_LEVEL_HIGH 0>,
+			     <GIC_SPI 43 IRQ_TYPE_LEVEL_HIGH 0>;
+	};
+
+	gpa8: gpa8-gpio-bank {
+		gpio-controller;
+		#gpio-cells = <2>;
+		interrupt-controller;
+		#interrupt-cells = <2>;
+		interrupts = <GIC_SPI 44 IRQ_TYPE_LEVEL_HIGH 0>,
+			     <GIC_SPI 45 IRQ_TYPE_LEVEL_HIGH 0>,
+			     <GIC_SPI 46 IRQ_TYPE_LEVEL_HIGH 0>,
+			     <GIC_SPI 47 IRQ_TYPE_LEVEL_HIGH 0>;
+	};
+
+	gpa9: gpa9-gpio-bank {
+		gpio-controller;
+		#gpio-cells = <2>;
+		interrupt-controller;
+		#interrupt-cells = <2>;
+		interrupts = <GIC_SPI 48 IRQ_TYPE_LEVEL_HIGH 0>,
+			     <GIC_SPI 49 IRQ_TYPE_LEVEL_HIGH 0>,
+			     <GIC_SPI 50 IRQ_TYPE_LEVEL_HIGH 0>,
+			     <GIC_SPI 51 IRQ_TYPE_LEVEL_HIGH 0>,
+			     <GIC_SPI 52 IRQ_TYPE_LEVEL_HIGH 0>,
+			     <GIC_SPI 53 IRQ_TYPE_LEVEL_HIGH 0>,
+			     <GIC_SPI 54 IRQ_TYPE_LEVEL_HIGH 0>;
+	};
+
+	gpa10: gpa10-gpio-bank {
+		gpio-controller;
+		#gpio-cells = <2>;
+		interrupt-controller;
+		#interrupt-cells = <2>;
+		interrupts = <GIC_SPI 55 IRQ_TYPE_LEVEL_HIGH 0>,
+			     <GIC_SPI 56 IRQ_TYPE_LEVEL_HIGH 0>,
+			     <GIC_SPI 57 IRQ_TYPE_LEVEL_HIGH 0>,
+			     <GIC_SPI 58 IRQ_TYPE_LEVEL_HIGH 0>,
+			     <GIC_SPI 59 IRQ_TYPE_LEVEL_HIGH 0>;
+	};
+};
+
+&pinctrl_gpio_custom_alive {
+	gpn0: gpn0-gpio-bank {
+		gpio-controller;
+		#gpio-cells = <2>;
+		interrupt-controller;
+		#interrupt-cells = <2>;
+		interrupts = <GIC_SPI 0 IRQ_TYPE_LEVEL_HIGH 0>;
+	};
+
+	gpn1: gpn1-gpio-bank {
+		gpio-controller;
+		#gpio-cells = <2>;
+		interrupt-controller;
+		#interrupt-cells = <2>;
+		interrupts = <GIC_SPI 1 IRQ_TYPE_LEVEL_HIGH 0>;
+	};
+
+	gpn2: gpn2-gpio-bank {
+		gpio-controller;
+		#gpio-cells = <2>;
+		interrupt-controller;
+		#interrupt-cells = <2>;
+		interrupts = <GIC_SPI 2 IRQ_TYPE_LEVEL_HIGH 0>;
+	};
+
+	gpn3: gpn3-gpio-bank {
+		gpio-controller;
+		#gpio-cells = <2>;
+		interrupt-controller;
+		#interrupt-cells = <2>;
+		interrupts = <GIC_SPI 3 IRQ_TYPE_LEVEL_HIGH 0>;
+	};
+
+	gpn4: gpn4-gpio-bank {
+		gpio-controller;
+		#gpio-cells = <2>;
+		interrupt-controller;
+		#interrupt-cells = <2>;
+		interrupts = <GIC_SPI 4 IRQ_TYPE_LEVEL_HIGH 0>;
+	};
+
+	gpn5: gpn5-gpio-bank {
+		gpio-controller;
+		#gpio-cells = <2>;
+		interrupt-controller;
+		#interrupt-cells = <2>;
+		interrupts = <GIC_SPI 5 IRQ_TYPE_LEVEL_HIGH 0>;
+	};
+
+	gpn6: gpn6-gpio-bank {
+		gpio-controller;
+		#gpio-cells = <2>;
+		interrupt-controller;
+		#interrupt-cells = <2>;
+		interrupts = <GIC_SPI 6 IRQ_TYPE_LEVEL_HIGH 0>;
+	};
+
+	gpn7: gpn7-gpio-bank {
+		gpio-controller;
+		#gpio-cells = <2>;
+		interrupt-controller;
+		#interrupt-cells = <2>;
+		interrupts = <GIC_SPI 7 IRQ_TYPE_LEVEL_HIGH 0>;
+	};
+
+	gpn8: gpn8-gpio-bank {
+		gpio-controller;
+		#gpio-cells = <2>;
+		interrupt-controller;
+		#interrupt-cells = <2>;
+		interrupts = <GIC_SPI 8 IRQ_TYPE_LEVEL_HIGH 0>;
+	};
+
+	gpn9: gpn9-gpio-bank {
+		gpio-controller;
+		#gpio-cells = <2>;
+		interrupt-controller;
+		#interrupt-cells = <2>;
+		interrupts = <GIC_SPI 9 IRQ_TYPE_LEVEL_HIGH 0>;
+	};
+};
+
+&pinctrl_far_alive {
+	gpa5: gpa5-gpio-bank {
+		gpio-controller;
+		#gpio-cells = <2>;
+		interrupt-controller;
+		#interrupt-cells = <2>;
+		interrupts = <GIC_SPI 60 IRQ_TYPE_LEVEL_HIGH 0>,
+			     <GIC_SPI 61 IRQ_TYPE_LEVEL_HIGH 0>,
+			     <GIC_SPI 62 IRQ_TYPE_LEVEL_HIGH 0>,
+			     <GIC_SPI 63 IRQ_TYPE_LEVEL_HIGH 0>,
+			     <GIC_SPI 64 IRQ_TYPE_LEVEL_HIGH 0>,
+			     <GIC_SPI 65 IRQ_TYPE_LEVEL_HIGH 0>,
+			     <GIC_SPI 66 IRQ_TYPE_LEVEL_HIGH 0>,
+			     <GIC_SPI 67 IRQ_TYPE_LEVEL_HIGH 0>;
+	};
+};
diff --git a/arch/arm64/boot/dts/exynos/google/gs401-pinctrl.h b/arch/arm64/boot/dts/exynos/google/gs401-pinctrl.h
new file mode 100644
index 000000000000..eb33156d9ab3
--- /dev/null
+++ b/arch/arm64/boot/dts/exynos/google/gs401-pinctrl.h
@@ -0,0 +1,18 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+/*
+ * Pinctrl binding constants for GS401
+ *
+ * Copyright 2020-2023 Google LLC
+ */
+
+#ifndef __DTS_ARM64_SAMSUNG_EXYNOS_GOOGLE_PINCTRL_GS401_H__
+#define __DTS_ARM64_SAMSUNG_EXYNOS_GOOGLE_PINCTRL_GS401_H__
+
+#define GS401_PIN_PULL_NONE		0
+#define GS401_PIN_PULL_UP		3
+
+#define GS401_PIN_DRV_2_5_MA		0
+
+#define GS401_PIN_FUNC_EINT		0xf
+
+#endif /* __DTS_ARM64_SAMSUNG_EXYNOS_GOOGLE_PINCTRL_GS401_H__ */
diff --git a/arch/arm64/boot/dts/exynos/google/gs401.dtsi b/arch/arm64/boot/dts/exynos/google/gs401.dtsi
new file mode 100644
index 000000000000..2711ca06e64b
--- /dev/null
+++ b/arch/arm64/boot/dts/exynos/google/gs401.dtsi
@@ -0,0 +1,544 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * GS401 SoC
+ *
+ * Copyright (C) 2025-2026 Trijal Saha <trijalsaha2012@gmail.com>
+ * Copyright (C) 2026 Luka Gejak <luka.gejak@linux.dev>
+ */
+
+#include <dt-bindings/clock/google,gs301.h>
+#include <dt-bindings/interrupt-controller/arm-gic.h>
+
+/ {
+	compatible = "google,gs401";
+	#address-cells = <2>;
+	#size-cells = <1>;
+
+	interrupt-parent = <&gic>;
+
+	aliases {
+		pinctrl0 = &pinctrl_gpio_alive;
+		pinctrl1 = &pinctrl_gpio_custom_alive;
+		pinctrl2 = &pinctrl_far_alive;
+	};
+
+	ext_24_5m: clock-1 {
+		compatible = "fixed-clock";
+		#clock-cells = <0>;
+	};
+
+	ext_200m: clock-2 {
+		compatible = "fixed-clock";
+		#clock-cells = <0>;
+		clock-output-names = "ext-200m";
+	};
+
+	cpus {
+		#address-cells = <1>;
+		#size-cells = <0>;
+
+		cpu-map {
+			cluster0 {
+				core0 {
+					cpu = <&cpu0>;
+				};
+
+				core1 {
+					cpu = <&cpu1>;
+				};
+
+				core2 {
+					cpu = <&cpu2>;
+				};
+
+				core3 {
+					cpu = <&cpu3>;
+				};
+			};
+
+			cluster1 {
+				core0 {
+					cpu = <&cpu4>;
+				};
+
+				core1 {
+					cpu = <&cpu5>;
+				};
+
+				core2 {
+					cpu = <&cpu6>;
+				};
+			};
+
+			cluster2 {
+				core0 {
+					cpu = <&cpu7>;
+				};
+			};
+		};
+
+		cpu0: cpu@0 {
+			device_type = "cpu";
+			compatible = "arm,cortex-a520";
+			reg = <0x0000>;
+			enable-method = "psci";
+			i-cache-size = <0x10000>;
+			i-cache-line-size = <64>;
+			i-cache-sets = <256>;
+			d-cache-size = <0x10000>;
+			d-cache-line-size = <64>;
+			d-cache-sets = <256>;
+			next-level-cache = <&l2_cache0>;
+			capacity-dmips-mhz = <443>;
+		};
+
+		cpu1: cpu@100 {
+			device_type = "cpu";
+			compatible = "arm,cortex-a520";
+			reg = <0x0100>;
+			enable-method = "psci";
+			i-cache-size = <0x10000>;
+			i-cache-line-size = <64>;
+			i-cache-sets = <256>;
+			d-cache-size = <0x10000>;
+			d-cache-line-size = <64>;
+			d-cache-sets = <256>;
+			next-level-cache = <&l2_cache0>;
+			capacity-dmips-mhz = <443>;
+		};
+
+		cpu2: cpu@200 {
+			device_type = "cpu";
+			compatible = "arm,cortex-a520";
+			reg = <0x0200>;
+			enable-method = "psci";
+			i-cache-size = <0x10000>;
+			i-cache-line-size = <64>;
+			i-cache-sets = <256>;
+			d-cache-size = <0x10000>;
+			d-cache-line-size = <64>;
+			d-cache-sets = <256>;
+			next-level-cache = <&l2_cache1>;
+			capacity-dmips-mhz = <443>;
+		};
+
+		cpu3: cpu@300 {
+			device_type = "cpu";
+			compatible = "arm,cortex-a520";
+			reg = <0x0300>;
+			enable-method = "psci";
+			i-cache-size = <0x10000>;
+			i-cache-line-size = <64>;
+			i-cache-sets = <256>;
+			d-cache-size = <0x10000>;
+			d-cache-line-size = <64>;
+			d-cache-sets = <256>;
+			next-level-cache = <&l2_cache1>;
+			capacity-dmips-mhz = <443>;
+		};
+
+		cpu4: cpu@400 {
+			device_type = "cpu";
+			compatible = "arm,cortex-a720";
+			reg = <0x0400>;
+			enable-method = "psci";
+			i-cache-size = <0x10000>;
+			i-cache-line-size = <64>;
+			i-cache-sets = <256>;
+			d-cache-size = <0x10000>;
+			d-cache-line-size = <64>;
+			d-cache-sets = <256>;
+			next-level-cache = <&l2_cache2>;
+			capacity-dmips-mhz = <894>;
+		};
+
+		cpu5: cpu@500 {
+			device_type = "cpu";
+			compatible = "arm,cortex-a720";
+			reg = <0x0500>;
+			enable-method = "psci";
+			i-cache-size = <0x10000>;
+			i-cache-line-size = <64>;
+			i-cache-sets = <256>;
+			d-cache-size = <0x10000>;
+			d-cache-line-size = <64>;
+			d-cache-sets = <256>;
+			next-level-cache = <&l2_cache3>;
+			capacity-dmips-mhz = <894>;
+		};
+
+		cpu6: cpu@600 {
+			device_type = "cpu";
+			compatible = "arm,cortex-a720";
+			reg = <0x0600>;
+			enable-method = "psci";
+			i-cache-size = <0x10000>;
+			i-cache-line-size = <64>;
+			i-cache-sets = <256>;
+			d-cache-size = <0x10000>;
+			d-cache-line-size = <64>;
+			d-cache-sets = <256>;
+			next-level-cache = <&l2_cache4>;
+			capacity-dmips-mhz = <894>;
+		};
+
+		cpu7: cpu@700 {
+			device_type = "cpu";
+			compatible = "arm,cortex-x4";
+			reg = <0x0700>;
+			enable-method = "psci";
+			i-cache-size = <0x10000>;
+			i-cache-line-size = <64>;
+			i-cache-sets = <256>;
+			d-cache-size = <0x10000>;
+			d-cache-line-size = <64>;
+			d-cache-sets = <256>;
+			next-level-cache = <&l2_cache5>;
+			capacity-dmips-mhz = <1024>;
+		};
+
+		l2_cache0: l2-cache0 {
+			compatible = "cache";
+			cache-level = <2>;
+			cache-unified;
+			cache-size = <0x80000>;
+			cache-line-size = <64>;
+			cache-sets = <1024>;
+			next-level-cache = <&l3_cache>;
+		};
+
+		l2_cache1: l2-cache1 {
+			compatible = "cache";
+			cache-level = <2>;
+			cache-unified;
+			cache-size = <0x80000>;
+			cache-line-size = <64>;
+			cache-sets = <1024>;
+			next-level-cache = <&l3_cache>;
+		};
+
+		l2_cache2: l2-cache2 {
+			compatible = "cache";
+			cache-level = <2>;
+			cache-unified;
+			cache-size = <0x80000>;
+			cache-line-size = <64>;
+			cache-sets = <1024>;
+			next-level-cache = <&l3_cache>;
+		};
+
+		l2_cache3: l2-cache3 {
+			compatible = "cache";
+			cache-level = <2>;
+			cache-unified;
+			cache-size = <0x80000>;
+			cache-line-size = <64>;
+			cache-sets = <1024>;
+			next-level-cache = <&l3_cache>;
+		};
+
+		l2_cache4: l2-cache4 {
+			compatible = "cache";
+			cache-level = <2>;
+			cache-unified;
+			cache-size = <0x80000>;
+			cache-line-size = <64>;
+			cache-sets = <1024>;
+			next-level-cache = <&l3_cache>;
+		};
+
+		l2_cache5: l2-cache5 {
+			compatible = "cache";
+			cache-level = <2>;
+			cache-unified;
+			cache-size = <0x200000>;
+			cache-line-size = <64>;
+			cache-sets = <4096>;
+			next-level-cache = <&l3_cache>;
+		};
+
+		l3_cache: l3-cache {
+			compatible = "cache";
+			cache-level = <3>;
+			cache-unified;
+			cache-size = <0x600000>;
+			cache-line-size = <64>;
+			cache-sets = <8192>;
+		};
+	};
+
+	/* Required by the bootloader. */
+	ect {
+	};
+
+	pmu-0 {
+		compatible = "arm,cortex-a520-pmu";
+		interrupts = <GIC_PPI 7 IRQ_TYPE_LEVEL_HIGH &ppi_cluster0>;
+	};
+
+	pmu-1 {
+		compatible = "arm,cortex-a720-pmu";
+		interrupts = <GIC_PPI 7 IRQ_TYPE_LEVEL_HIGH &ppi_cluster1>;
+	};
+
+	pmu-2 {
+		compatible = "arm,cortex-x4-pmu";
+		interrupts = <GIC_PPI 7 IRQ_TYPE_LEVEL_HIGH &ppi_cluster2>;
+	};
+
+	pmu-3 {
+		compatible = "arm,dsu-pmu";
+		interrupts = <GIC_SPI 178 IRQ_TYPE_LEVEL_HIGH 0>;
+		cpus = <&cpu0>, <&cpu1>, <&cpu2>, <&cpu3>,
+		       <&cpu4>, <&cpu5>, <&cpu6>, <&cpu7>;
+	};
+
+	psci {
+		compatible = "arm,psci-1.0";
+		method = "smc";
+	};
+
+	reserved_memory: reserved-memory {
+		ranges;
+		#address-cells = <2>;
+		#size-cells = <1>;
+
+		gsa_reserved_protected: gsa@90200000 {
+			reg = <0x0 0x90200000 0x00400000>;
+			no-map;
+		};
+
+		gxp_scratchpad_reserved: gxp-scratchpad@91300000 {
+			reg = <0x0 0x91300000 0x00060000>;
+			no-map;
+		};
+
+		iif_wait_table_reserved: iif-wait-table@91360000 {
+			reg = <0x0 0x91360000 0x00020000>;
+			no-map;
+		};
+
+		iif_signal_table_reserved: iif-signal-table@91380000 {
+			reg = <0x0 0x91380000 0x00020000>;
+			no-map;
+		};
+
+		gxp_secure_data_reserved: gxp-secure-data@91400000 {
+			reg = <0x0 0x91400000 0x00900000>;
+			no-map;
+		};
+
+		gxp_fw_reserved: gxp-fw@91d00000 {
+			reg = <0x0 0x91d00000 0x00300000>;
+			no-map;
+		};
+
+		gxp_mcu_fw_reserved: gxp-mcu-fw@92000000 {
+			reg = <0x0 0x92000000 0x00400000>;
+			no-map;
+		};
+
+		tpu_fw_reserved: tpu-fw@92e00000 {
+			reg = <0x0 0x92e00000 0x01200000>;
+			no-map;
+		};
+
+		aoc_reserved: aoc@94000000 {
+			reg = <0x0 0x94000000 0x03000000>;
+			no-map;
+		};
+
+		dss_log_reserved: dss-log-reserved@fd3f0000 {
+			reg = <0x0 0xfd3f0000 0x0000e000>;
+			no-map;
+		};
+
+		debug_kinfo_reserved: debug-kinfo-reserved@fd3fe000 {
+			reg = <0x0 0xfd3fe000 0x00001000>;
+			no-map;
+		};
+
+		bldr_log_reserved: bldr-log-reserved@fd800000 {
+			reg = <0x0 0xfd800000 0x00100000>;
+			no-map;
+		};
+	};
+
+	soc: soc@0 {
+		compatible = "simple-bus";
+		ranges = <0x0 0x0 0x0 0x40000000>;
+		#address-cells = <1>;
+		#size-cells = <1>;
+
+		cmu_misc: clock-controller@10010000 {
+			compatible = "google,gs401-cmu-misc",
+				     "google,gs301-cmu-misc";
+			reg = <0x10010000 0x10000>;
+			#clock-cells = <1>;
+			clocks = <&cmu_top CLK_DOUT_CMU_MISC_NOC>,
+				 <&cmu_top CLK_DOUT_CMU_MISC_SC>,
+				 <&ext_24_5m>;
+			clock-names = "bus", "sss", "oscclk";
+			samsung,sysreg = <&sysreg_misc>;
+		};
+
+		sysreg_misc: syscon@10030000 {
+			compatible = "google,gs401-misc-sysreg",
+				     "google,gs301-misc-sysreg", "syscon";
+			reg = <0x10030000 0x10000>;
+			clocks = <&cmu_misc CLK_GOUT_MISC_SYSREG_MISC_PCLK>;
+		};
+
+		watchdog_cl0: watchdog@10060000 {
+			compatible = "google,gs401-wdt", "google,gs301-wdt";
+			reg = <0x10060000 0x100>;
+			clocks = <&cmu_misc CLK_GOUT_MISC_WDT_CLUSTER0_PCLK>,
+				 <&ext_24_5m>;
+			clock-names = "watchdog", "watchdog_src";
+			interrupts = <GIC_SPI 767 IRQ_TYPE_LEVEL_HIGH 0>;
+			samsung,cluster-index = <0>;
+			samsung,syscon-phandle = <&pmu_system_controller>;
+
+			status = "disabled";
+		};
+
+		watchdog_cl1: watchdog@10070000 {
+			compatible = "google,gs401-wdt", "google,gs301-wdt";
+			reg = <0x10070000 0x100>;
+			clocks = <&cmu_misc CLK_GOUT_MISC_WDT_CLUSTER1_PCLK>,
+				 <&ext_24_5m>;
+			clock-names = "watchdog", "watchdog_src";
+			interrupts = <GIC_SPI 768 IRQ_TYPE_LEVEL_HIGH 0>;
+			samsung,cluster-index = <1>;
+			samsung,syscon-phandle = <&pmu_system_controller>;
+
+			status = "disabled";
+		};
+
+		gic: interrupt-controller@10400000 {
+			compatible = "arm,gic-v3";
+			reg = <0x10400000 0x10000>, /* GICD */
+			      <0x10440000 0x100000>; /* GICR */
+			#address-cells = <0>;
+			#interrupt-cells = <4>;
+			interrupt-controller;
+			interrupts = <GIC_PPI 9 IRQ_TYPE_LEVEL_HIGH 0>;
+
+			ppi-partitions {
+				ppi_cluster0: interrupt-partition-0 {
+					affinity = <&cpu0 &cpu1 &cpu2 &cpu3>;
+				};
+
+				ppi_cluster1: interrupt-partition-1 {
+					affinity = <&cpu4 &cpu5 &cpu6>;
+				};
+
+				ppi_cluster2: interrupt-partition-2 {
+					affinity = <&cpu7>;
+				};
+			};
+		};
+
+		pinctrl_gpio_custom_alive: pinctrl@15060000 {
+			compatible = "google,gs401-pinctrl",
+				     "google,gs301-pinctrl";
+			reg = <0x15060000 0x00001000>;
+			clocks = <&cmu_apm
+				  CLK_GOUT_APM_APBIF_GPIO_CUSTOM_ALIVE_PCLK>;
+			clock-names = "pclk";
+
+			wakeup-interrupt-controller {
+				compatible = "google,gs401-wakeup-eint",
+					     "google,gs301-wakeup-eint",
+					     "samsung,exynos850-wakeup-eint",
+					     "samsung,exynos7-wakeup-eint";
+			};
+		};
+
+		cmu_apm: clock-controller@15400000 {
+			compatible = "google,gs401-cmu-apm",
+				     "google,gs301-cmu-apm";
+			reg = <0x15400000 0x10000>;
+			#clock-cells = <1>;
+			clocks = <&ext_24_5m>;
+			clock-names = "oscclk";
+			samsung,sysreg = <&sysreg_apm>;
+		};
+
+		sysreg_apm: syscon@15420000 {
+			compatible = "google,gs401-apm-sysreg",
+				     "google,gs301-apm-sysreg", "syscon";
+			reg = <0x15420000 0x10000>;
+		};
+
+		pmu_system_controller: system-controller@15460000 {
+			compatible = "google,gs401-pmu", "google,gs301-pmu";
+			reg = <0x15460000 0x10000>;
+
+			reboot-mode {
+				compatible = "syscon-reboot-mode";
+				offset = <0x0810>; /* EXYNOS_PMU_SYSIP_DAT0 */
+				mode-bootloader = <0xfc>;
+				mode-charge = <0x0a>;
+				mode-dm-verity-device-corrupted = <0x50>;
+				mode-fastboot = <0xfa>;
+				mode-reboot-ab-update = <0x52>;
+				mode-recovery = <0xff>;
+				mode-rescue = <0xf9>;
+				mode-shutdown-thermal = <0x51>;
+				mode-shutdown-thermal-battery = <0x51>;
+			};
+		};
+
+		pinctrl_gpio_alive: pinctrl@154d0000 {
+			compatible = "google,gs401-pinctrl",
+				     "google,gs301-pinctrl";
+			reg = <0x154d0000 0x00001000>;
+			clocks = <&cmu_apm CLK_GOUT_APM_APBIF_GPIO_ALIVE_PCLK>;
+			clock-names = "pclk";
+
+			wakeup-interrupt-controller {
+				compatible = "google,gs401-wakeup-eint",
+					     "google,gs301-wakeup-eint",
+					     "samsung,exynos850-wakeup-eint",
+					     "samsung,exynos7-wakeup-eint";
+			};
+		};
+
+		pinctrl_far_alive: pinctrl@154e0000 {
+			compatible = "google,gs401-pinctrl",
+				     "google,gs301-pinctrl";
+			reg = <0x154e0000 0x00001000>;
+			clocks = <&cmu_apm
+				  CLK_GOUT_APM_APBIF_GPIO_FAR_ALIVE_PCLK>;
+			clock-names = "pclk";
+
+			wakeup-interrupt-controller {
+				compatible = "google,gs401-wakeup-eint",
+					     "google,gs301-wakeup-eint",
+					     "samsung,exynos850-wakeup-eint",
+					     "samsung,exynos7-wakeup-eint";
+			};
+		};
+
+		cmu_top: clock-controller@26040000 {
+			compatible = "google,gs401-cmu-top",
+				     "google,gs301-cmu-top";
+			reg = <0x26040000 0x10000>;
+			#clock-cells = <1>;
+			clocks = <&ext_24_5m>;
+			clock-names = "oscclk";
+		};
+	};
+
+	timer {
+		compatible = "arm,armv8-timer";
+		interrupts = <GIC_PPI 13 IRQ_TYPE_LEVEL_LOW 0>,
+			     <GIC_PPI 14 IRQ_TYPE_LEVEL_LOW 0>,
+			     <GIC_PPI 11 IRQ_TYPE_LEVEL_LOW 0>,
+			     <GIC_PPI 10 IRQ_TYPE_LEVEL_LOW 0>,
+			     <GIC_PPI 12 IRQ_TYPE_LEVEL_LOW 0>;
+	};
+};
+
+#include "gs401-pinctrl.dtsi"
-- 
2.98.0

