Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798575836;
	b=M+IwttYxJ12Bfc4e5Lvhb2uErtdXKiNAcrsZ1Zk1044Cene3fDuE+i62lf+umENSKMpW
	 qXQWFS3Rdeti1CGaA3faSaHIIF/YQNDIGO2+6OXuW9HoRVO9l8mu6RQii1TFj6FlvW6W5
	 2BmU3J/sfFC47RLI5Ii+DTYw7HHXHBca4McdIVlmWVI0K/14ZhwwCVK0Sxpy4gYLMf6sq
	 CFDXQq5XgJNt6sk+AuEugeZ75n2KWATrOlfU36qguMXcYCA2Zi3uoaR4E+Bk1UYY96Spy
	 0FuueyY+GPAzr+Q50RDo16fsGNbCjpuhMd8L+ftiGQUm86LS1nLxy5oZR3sTu86JH2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798575836;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=UbJQudg941k0Lx+eLzG150+xOoxbd2HP+sPKQpXr2Ws=;
	b=BEzkz3pWd/saIn5ZDQ5Aaf6iGGVtPG+M09teUYrMyCOWnfEKfNzfWOwT5/a1wzaryD1o
	 evaWpoJCMTuBHqg1MoM5x6QSTOXGGmZ1mZVDpUxG2GfY2hFaJhgR4Nc9rjqVuuMUpQWt/
	 jqvGDhWI03ositM6ssFxW6U4IcrfUJ8atBzlKNn90WHzHOYOAefO8hhQUF9yJUUfyrmSS
	 gxkMHNw0EQgjen5m3JaTHTjAH6bFUEc9QVjC4Zn3s6CNDGsBExCQzQZ0Bibar2adHge8F
	 d/GewPupOrNSlUhtmDk61E1MVTJZS6aYR/yKXO5VblFywHfemU5clcsQ53EEAjMnD/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cw6F0bX+;
	arc=none smtp.remote-ip=209.85.160.181
Received: from mail-qt1-f181.google.com (mail-qt1-f181.google.com [209.85.160.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA8F360A3826
	for <linux-watchdog@vger.kernel.org>; Tue, 29 Dec 2026 20:23:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA8F360A3826
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cw6F0bX+
Received: by mail-qt1-f181.google.com with SMTP id d75a77b69052e-5624511ebc5so22129511cf.3
        for <linux-watchdog@vger.kernel.org>; Tue, 29 Dec 2026 12:23:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798575835; x=1799180635; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UbJQudg941k0Lx+eLzG150+xOoxbd2HP+sPKQpXr2Ws=;
        b=cw6F0bX+AiYe1JuqLZO/wKVnnCgdth2/b1StS/mhc93vp/SaGxMMwvLYzRcPy2gLJp
         X2CD4sN5w7kJzaubrS8mzEcUz35xrDtgfHj074UuUCNQBVOVizcrstg9cZ8fsvN9Fxa/
         7Ota79Apqsh4r5PFGj1JnYDl3dBx4GG4AifnM8d5nzfH14hfP6Q6vgiGFFS9DGMe9LKB
         vxnkGKby/NAmr1hpSDF8v/XG9kMnjgGlgVqR7eaUuH/3I0itjeskMo7TYt6m1YUTyGtR
         6me2ioNt4pS1tKTlrQv5hhDgQ1yrfXCa/F6a4JUa/XcbMS6+FE2+fFxagP8MhRAY8g5v
         TE6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798575835; x=1799180635;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UbJQudg941k0Lx+eLzG150+xOoxbd2HP+sPKQpXr2Ws=;
        b=1wWQdgMag8WgiJ1HKAXhO0UrwYctpqiScWXWcLTVWPqgD81VmBtkMfsxUbrQBMUrLg
         i778KUF4RjPky+8hJcSQsH3gvVgbZeVfSKHK3xkuYvXW/gvsEnnApOIfQWEnplUBUYap
         lBcCLJzJ+pDPHZIDHrcu3YzXJLumM+O590j1owGDHLkpkPMYRXMqbO9kEiNs3BIcnYwr
         8Ot+BI3bTMugu3jHbPVU41mYR9US2hcsorFcON7tZj91dcXvxPqc5MB3ysKIQ+tdNBBy
         +s3WU0Ni3L+5M0N40q0f20qJp7grla3HzfQF/Ia2ubkKEDQAdHB424nBE0om1MG+Mm4e
         LFhw==
X-Forwarded-Encrypted: i=1; AL+hErG7U7gpq2oxbj3kH5macQZT7t4AMdluRmr4zNHugMW+l5VnkvSl3FnrNLhNhKH4XsZsVhvB9nPtbRrMOS6uqA==@vger.kernel.org
X-Gm-Message-State: AB4q+uE2Q3jMrHpKOsyECgPlvsW5Sv3o+YjooaJdT3TgGw/xvhskBGtd
	VA0+t7cvkLHR5TPHNtjtCsl47mulyT4X0U2XfBpHoJ0dKqEvlZkBgWif
X-Gm-Gg: AZFdTZenMwJeOmJOUvdzMfgKmqAx+rftojdnx6MXhleWIXjAZP72ieBWqyPS21sulR9
	yOiguuPaIb/92AEhMztxD1KxCNyWj3jO5FYkdV6FkpsDN7xlNiGoJK8tMAQqnUWwXkf1aQ5G5Mk
	1LD+F9+3wrinlJnVBsHiPM3uIeUm+7ZDwEnye/kMsmqI/KyK9Z6o0cBJWWe37Ta24KFt0KwO5fm
	Wz2Qd+QUJVEkl8sbL29GzwtrmdDadSRhI3Xw5gq6sT9/heYLkia5Wd3UuZ5cEBWw9mdBEaTNMk9
	qkYDst96S3BHtDoR6Q81Nn+qggQtnot9g2WzuyYFd0q534ExrOVoKjTG87B4c9gf7CDW0UvLzVo
	+sH8WFcSTfkxjT8LXNVMcx9RNj371fM73DtbmPqlY7BotGOTqIZzsMpbTPsahotTWicX1Rl2s4H
	RMrORkLhDmcOk2F+N1DT/LEIbkYzEIgIBzZb2dRbNEduN2g/vTn/AYQ8esq/GrjgrUVSiAND9Ct
	FzqnLiuCdoeNE2Yo3GcVwKTGeX0VmJk4RsByUfA2NAzHNaGTGDuFUOTFHsQzbjZdRzbARHq1aZ0
	z2TJOPaURQh5WgHqg0aoTBW6T0oniRoDRuDvjyTJxYzOPEzJkQ4S9ygsA9cE6qDvwGtW91zUXee
	eveH7bmykQTqjK5SejsT737uVX+C6XT/VfMMxBACuJ4Fl/lEXP1s2WVmQr7q+
X-Received: by 2002:ac8:598b:0:b0:560:83da:8177 with SMTP id d75a77b69052e-5608f42edf8mr416868431cf.9.1798575834900;
        Tue, 29 Dec 2026 12:23:54 -0800 (PST)
Received: from cachyos-mpg-x870e ([142.188.21.115])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5607c73cae7sm230888251cf.20.2026.12.29.12.23.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 12:23:54 -0800 (PST)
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
Subject: [PATCH 12/12] arm64: dts: exynos: google: Add initial Pixel 9 family board support
Date: Tue, 29 Dec 2026 15:19:55 -0500
Message-ID: <20261229201955.731569-13-trijalsaha2012@gmail.com>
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

Describe the memory, the boot framebuffer and the power and volume keys of
the five Pixel 9 boards, and enable both watchdogs with a timeout of 30
seconds. The first 8 GiB of memory are common to all boards, and all but
the Pixel 9a add further banks. The bootloader requires the empty bootargs
property.

The framebuffer depends on the bootloader leaving automatic refresh enabled
on the display controller.

Co-developed-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Trijal Saha <trijalsaha2012@gmail.com>
---
 arch/arm64/boot/dts/exynos/google/Makefile    |   7 +-
 .../boot/dts/exynos/google/gs401-caiman.dts   |  50 +++++++
 .../boot/dts/exynos/google/gs401-comet.dts    |  50 +++++++
 .../boot/dts/exynos/google/gs401-komodo.dts   |  50 +++++++
 .../dts/exynos/google/gs401-pixel-common.dtsi | 126 ++++++++++++++++++
 .../boot/dts/exynos/google/gs401-tegu.dts     |  30 +++++
 .../boot/dts/exynos/google/gs401-tokay.dts    |  40 ++++++
 7 files changed, 352 insertions(+), 1 deletion(-)
 create mode 100644 arch/arm64/boot/dts/exynos/google/gs401-caiman.dts
 create mode 100644 arch/arm64/boot/dts/exynos/google/gs401-comet.dts
 create mode 100644 arch/arm64/boot/dts/exynos/google/gs401-komodo.dts
 create mode 100644 arch/arm64/boot/dts/exynos/google/gs401-pixel-common.dtsi
 create mode 100644 arch/arm64/boot/dts/exynos/google/gs401-tegu.dts
 create mode 100644 arch/arm64/boot/dts/exynos/google/gs401-tokay.dts

diff --git a/arch/arm64/boot/dts/exynos/google/Makefile b/arch/arm64/boot/dts/exynos/google/Makefile
index 7385f82b03c9..0ba5d7262183 100644
--- a/arch/arm64/boot/dts/exynos/google/Makefile
+++ b/arch/arm64/boot/dts/exynos/google/Makefile
@@ -2,4 +2,9 @@
 
 dtb-$(CONFIG_ARCH_EXYNOS) += \
 	gs101-oriole.dtb \
-	gs101-raven.dtb
+	gs101-raven.dtb \
+	gs401-caiman.dtb \
+	gs401-comet.dtb \
+	gs401-komodo.dtb \
+	gs401-tegu.dtb \
+	gs401-tokay.dtb
diff --git a/arch/arm64/boot/dts/exynos/google/gs401-caiman.dts b/arch/arm64/boot/dts/exynos/google/gs401-caiman.dts
new file mode 100644
index 000000000000..d42dd8623ad6
--- /dev/null
+++ b/arch/arm64/boot/dts/exynos/google/gs401-caiman.dts
@@ -0,0 +1,50 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Caiman Device Tree
+ *
+ * Copyright (C) 2025-2026 Trijal Saha <trijalsaha2012@gmail.com>
+ * Copyright (C) 2026 Luka Gejak <luka.gejak@linux.dev>
+ */
+
+/dts-v1/;
+
+#include "gs401-pixel-common.dtsi"
+
+/ {
+	model = "Caiman";
+	compatible = "google,gs401-caiman", "google,gs401";
+
+	memory@a00000000 {
+		device_type = "memory";
+		reg = <0xa 0x00000000 0x80000000>;
+	};
+
+	memory@a80000000 {
+		device_type = "memory";
+		reg = <0xa 0x80000000 0x80000000>;
+	};
+
+	memory@b00000000 {
+		device_type = "memory";
+		reg = <0xb 0x00000000 0x80000000>;
+	};
+
+	memory@b80000000 {
+		device_type = "memory";
+		reg = <0xb 0x80000000 0x60f83000>;
+	};
+};
+
+&cont_splash_mem {
+	reg = <0x0 0xfac00000 (1280 * 2856 * 4)>;
+
+	status = "okay";
+};
+
+&framebuffer0 {
+	width = <1280>;
+	height = <2856>;
+	stride = <(1280 * 4)>;
+
+	status = "okay";
+};
diff --git a/arch/arm64/boot/dts/exynos/google/gs401-comet.dts b/arch/arm64/boot/dts/exynos/google/gs401-comet.dts
new file mode 100644
index 000000000000..fcac61d5caa9
--- /dev/null
+++ b/arch/arm64/boot/dts/exynos/google/gs401-comet.dts
@@ -0,0 +1,50 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Comet Device Tree
+ *
+ * Copyright (C) 2025-2026 Trijal Saha <trijalsaha2012@gmail.com>
+ * Copyright (C) 2026 Luka Gejak <luka.gejak@linux.dev>
+ */
+
+/dts-v1/;
+
+#include "gs401-pixel-common.dtsi"
+
+/ {
+	model = "Comet";
+	compatible = "google,gs401-comet", "google,gs401";
+
+	memory@a00000000 {
+		device_type = "memory";
+		reg = <0xa 0x00000000 0x80000000>;
+	};
+
+	memory@a80000000 {
+		device_type = "memory";
+		reg = <0xa 0x80000000 0x80000000>;
+	};
+
+	memory@b00000000 {
+		device_type = "memory";
+		reg = <0xb 0x00000000 0x80000000>;
+	};
+
+	memory@b80000000 {
+		device_type = "memory";
+		reg = <0xb 0x80000000 0x60f83000>;
+	};
+};
+
+&cont_splash_mem {
+	reg = <0x0 0xfac00000 (2076 * 2152 * 4)>;
+
+	status = "okay";
+};
+
+&framebuffer0 {
+	width = <2076>;
+	height = <2152>;
+	stride = <(2076 * 4)>;
+
+	status = "okay";
+};
diff --git a/arch/arm64/boot/dts/exynos/google/gs401-komodo.dts b/arch/arm64/boot/dts/exynos/google/gs401-komodo.dts
new file mode 100644
index 000000000000..badda2c933f1
--- /dev/null
+++ b/arch/arm64/boot/dts/exynos/google/gs401-komodo.dts
@@ -0,0 +1,50 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Komodo Device Tree
+ *
+ * Copyright (C) 2025-2026 Trijal Saha <trijalsaha2012@gmail.com>
+ * Copyright (C) 2026 Luka Gejak <luka.gejak@linux.dev>
+ */
+
+/dts-v1/;
+
+#include "gs401-pixel-common.dtsi"
+
+/ {
+	model = "Komodo";
+	compatible = "google,gs401-komodo", "google,gs401";
+
+	memory@a00000000 {
+		device_type = "memory";
+		reg = <0xa 0x00000000 0x80000000>;
+	};
+
+	memory@a80000000 {
+		device_type = "memory";
+		reg = <0xa 0x80000000 0x80000000>;
+	};
+
+	memory@b00000000 {
+		device_type = "memory";
+		reg = <0xb 0x00000000 0x80000000>;
+	};
+
+	memory@b80000000 {
+		device_type = "memory";
+		reg = <0xb 0x80000000 0x60f83000>;
+	};
+};
+
+&cont_splash_mem {
+	reg = <0x0 0xfac00000 (1344 * 2992 * 4)>;
+
+	status = "okay";
+};
+
+&framebuffer0 {
+	width = <1344>;
+	height = <2992>;
+	stride = <(1344 * 4)>;
+
+	status = "okay";
+};
diff --git a/arch/arm64/boot/dts/exynos/google/gs401-pixel-common.dtsi b/arch/arm64/boot/dts/exynos/google/gs401-pixel-common.dtsi
new file mode 100644
index 000000000000..0ae0f4a72e16
--- /dev/null
+++ b/arch/arm64/boot/dts/exynos/google/gs401-pixel-common.dtsi
@@ -0,0 +1,126 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Device Tree nodes common for all GS401-based Pixel phones
+ *
+ * Copyright (C) 2025-2026 Trijal Saha <trijalsaha2012@gmail.com>
+ * Copyright (C) 2026 Luka Gejak <luka.gejak@linux.dev>
+ */
+
+#include <dt-bindings/gpio/gpio.h>
+#include <dt-bindings/input/input.h>
+#include "gs401-pinctrl.h"
+#include "gs401.dtsi"
+
+/ {
+	chosen {
+		/* Required by the bootloader. */
+		bootargs = "";
+
+		framebuffer0: framebuffer-0 {
+			compatible = "simple-framebuffer";
+			memory-region = <&cont_splash_mem>;
+			format = "a8r8g8b8";
+
+			status = "disabled";
+		};
+	};
+
+	gpio-keys {
+		compatible = "gpio-keys";
+		pinctrl-0 = <&key_power>, <&key_voldown>, <&key_volup>;
+		pinctrl-names = "default";
+
+		button-power {
+			label = "KEY_POWER";
+			gpios = <&gpa4 0 GPIO_ACTIVE_LOW>;
+			wakeup-source;
+			linux,code = <KEY_POWER>;
+		};
+
+		button-vol-down {
+			label = "KEY_VOLUMEDOWN";
+			gpios = <&gpa4 1 GPIO_ACTIVE_LOW>;
+			wakeup-source;
+			linux,code = <KEY_VOLUMEDOWN>;
+		};
+
+		button-vol-up {
+			label = "KEY_VOLUMEUP";
+			gpios = <&gpa6 2 GPIO_ACTIVE_LOW>;
+			wakeup-source;
+			linux,code = <KEY_VOLUMEUP>;
+		};
+	};
+
+	memory@80000000 {
+		device_type = "memory";
+		reg = <0x0 0x80000000 0x80000000>;
+	};
+
+	memory@880000000 {
+		device_type = "memory";
+		reg = <0x8 0x80000000 0x80000000>;
+	};
+
+	memory@900000000 {
+		device_type = "memory";
+		reg = <0x9 0x00000000 0x80000000>;
+	};
+
+	memory@980000000 {
+		device_type = "memory";
+		reg = <0x9 0x80000000 0x80000000>;
+	};
+
+	reserved-memory {
+		cont_splash_mem: splash@fac00000 {
+			reg = <0x0 0xfac00000 0x0>;
+			no-map;
+
+			status = "disabled";
+		};
+	};
+};
+
+&ext_24_5m {
+	clock-frequency = <24576000>;
+};
+
+&ext_200m {
+	clock-frequency = <200000000>;
+};
+
+&pinctrl_gpio_alive {
+	key_power: key-power-pins {
+		samsung,pins = "gpa4-0";
+		samsung,pin-function = <GS401_PIN_FUNC_EINT>;
+		samsung,pin-pud = <GS401_PIN_PULL_UP>;
+		samsung,pin-drv = <GS401_PIN_DRV_2_5_MA>;
+	};
+
+	key_voldown: key-voldown-pins {
+		samsung,pins = "gpa4-1";
+		samsung,pin-function = <GS401_PIN_FUNC_EINT>;
+		samsung,pin-pud = <GS401_PIN_PULL_NONE>;
+		samsung,pin-drv = <GS401_PIN_DRV_2_5_MA>;
+	};
+
+	key_volup: key-volup-pins {
+		samsung,pins = "gpa6-2";
+		samsung,pin-function = <GS401_PIN_FUNC_EINT>;
+		samsung,pin-pud = <GS401_PIN_PULL_NONE>;
+		samsung,pin-drv = <GS401_PIN_DRV_2_5_MA>;
+	};
+};
+
+&watchdog_cl0 {
+	timeout-sec = <30>;
+
+	status = "okay";
+};
+
+&watchdog_cl1 {
+	timeout-sec = <30>;
+
+	status = "okay";
+};
diff --git a/arch/arm64/boot/dts/exynos/google/gs401-tegu.dts b/arch/arm64/boot/dts/exynos/google/gs401-tegu.dts
new file mode 100644
index 000000000000..2868a9f9ea4e
--- /dev/null
+++ b/arch/arm64/boot/dts/exynos/google/gs401-tegu.dts
@@ -0,0 +1,30 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Tegu Device Tree
+ *
+ * Copyright (C) 2025-2026 Trijal Saha <trijalsaha2012@gmail.com>
+ * Copyright (C) 2026 Luka Gejak <luka.gejak@linux.dev>
+ */
+
+/dts-v1/;
+
+#include "gs401-pixel-common.dtsi"
+
+/ {
+	model = "Tegu";
+	compatible = "google,gs401-tegu", "google,gs401";
+};
+
+&cont_splash_mem {
+	reg = <0x0 0xfac00000 (1080 * 2424 * 4)>;
+
+	status = "okay";
+};
+
+&framebuffer0 {
+	width = <1080>;
+	height = <2424>;
+	stride = <(1080 * 4)>;
+
+	status = "okay";
+};
diff --git a/arch/arm64/boot/dts/exynos/google/gs401-tokay.dts b/arch/arm64/boot/dts/exynos/google/gs401-tokay.dts
new file mode 100644
index 000000000000..81c0ecd42e32
--- /dev/null
+++ b/arch/arm64/boot/dts/exynos/google/gs401-tokay.dts
@@ -0,0 +1,40 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Tokay Device Tree
+ *
+ * Copyright (C) 2025-2026 Trijal Saha <trijalsaha2012@gmail.com>
+ * Copyright (C) 2026 Luka Gejak <luka.gejak@linux.dev>
+ */
+
+/dts-v1/;
+
+#include "gs401-pixel-common.dtsi"
+
+/ {
+	model = "Tokay";
+	compatible = "google,gs401-tokay", "google,gs401";
+
+	memory@a00000000 {
+		device_type = "memory";
+		reg = <0xa 0x00000000 0x80000000>;
+	};
+
+	memory@a80000000 {
+		device_type = "memory";
+		reg = <0xa 0x80000000 0x80000000>;
+	};
+};
+
+&cont_splash_mem {
+	reg = <0x0 0xfac00000 (1080 * 2424 * 4)>;
+
+	status = "okay";
+};
+
+&framebuffer0 {
+	width = <1080>;
+	height = <2424>;
+	stride = <(1080 * 4)>;
+
+	status = "okay";
+};
-- 
2.98.0

