Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=82.195.75.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798296670;
	b=n4vVV8masdnH2jdBgWF6MEMf7n+zKckF8sTJQ+DBH6GTlBJ/nqC3U8r9sOiE4U6u3nzJ
	 OJtFC3Pm3uYzT8tP9Qs2In+TSaJ13/hicLfcM1h9vMclve8TwIpOV7KwOwZKrXw6Eo7d0
	 K+0WyNqbGnK/YBp68Uv/Cpxhl402b/6xWt7Azf0HykdkIH0wRXgNfWgsFXbv9ntNahGE+
	 Sp+yubeVayRVFiNbfbG2Y2RE3ZTpzzEPydh5Uol8LQgtFgzoeh+C1wJeX5A1hFDKGRt3i
	 3onvMFFou9Q5XnEf06w95hbG7/xKqhfJsdnQv2nBKmCKjvgkw/ZJlVk/byzFFawpAyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798296670;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Debian-User;
	bh=sIflFCVnGfW1wQF7RTvFJybFjEscwyCH1aUVtpLxyNk=;
	b=SMR2K4cysbvrCS7mXpG85LbtNcohOCLjHCcDGQdrgdkrjeJAS4qmk3NkFE7FixBSSZ3B
	 VKfxfDRh4SAdO0ntg84Md0OlRfvusEIrgwVkZ5RrBoPGi1tTGEhpJya9qEkGnDBvB2QZ1
	 Xz835qGuIO4bmg27yJXjxBI/IOTrCnM+5XOjWazVePjWjiiz9X5V9pwFT/sVRn80jW4XW
	 UX+vzL1gI7dBECuC+EQzyfIUBoyNtZNtgRTDw1SNm3un/QjJys25YNPh7V27D9loLJLwo
	 ZdMVyyxcgAvMxgM+fWPZsS/8VucRBpvrDGedlmp7tvtmdS8NbkNk/xZoW1kAZsdQLTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=debian.org;
	spf=pass smtp.mailfrom=debian.org;
	dkim=pass header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b=NBOYvx29;
	arc=none smtp.remote-ip=82.195.75.108
Received: from stravinsky.debian.org (stravinsky.debian.org [82.195.75.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4511606A31A;
	Sat, 26 Dec 2026 14:51:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4511606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=debian.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=debian.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b=NBOYvx29
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=debian.org;
	s=smtpauto.stravinsky; h=X-Debian-User:Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=sIflFCVnGfW1wQF7RTvFJybFjEscwyCH1aUVtpLxyNk=; b=NBOYvx29qbyJvMwPQ62Vsv3WRu
	3EZf2nPpRmMtF9Bt5kdlbwDyyUQzaba9V3KP1eMnpi+SSdkUeiavRNpo5BSQ16BxBvt851OgofWcw
	hgSqdwUEne3RmPkTzWmTXVpJ+fWitUY5J8wzBjKCj/og/AflbODzDsYx7uZ9+y4CJ9JyzoU4DhVkI
	NoL5dmOGikwMh/enWSMbGNQh6RvxWcFzHGTINbih+bpsGV5Ui7Zwf1XMJzhm+4hNxWjtJjqhdp2EW
	z4JV1WkotZIE/keOxfefGDydBhst740SEiLo+1q2y9Sz7QMoMl+O+8rXNHIbYTdBK/yS5py2wY0mQ
	7cX55pYA==;
Received: from authenticated-user
	by stravinsky.debian.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256)
	(Exim 4.96)
	(envelope-from <emfox@debian.org>)
	id 1xhT6v-004jCp-2m;
	Sat, 26 Dec 2026 14:51:06 +0000
From: Emfox Zhou <emfox@debian.org>
To: Arnd Bergmann <arnd@arndb.de>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Linus Walleij <linusw@kernel.org>
Cc: Drew Fustini <fustini@kernel.org>,
	soc@lists.linux.dev,
	Daniel Palmer <daniel@thingy.jp>,
	Romain Perier <romain.perier@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	linux-watchdog@vger.kernel.org
Subject: [PATCH v4 4/5] arm64: dts: mstar: add the M7642 SoC
Date: Sat, 26 Dec 2026 22:50:03 +0800
Message-ID: <20261226145004.5-5-emfox@debian.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261226145004.5-1-emfox@debian.org>
References: <20261226145004.5-1-emfox@debian.org>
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
X-Debian-User: emfox

The MStar M7642 is a TV SoC that MediaTek markets as the MT9652: four
Cortex-A73 cores, a GIC-400, the ARMv8 architected timer and an 8250
UART with an eight-byte register stride, plus the 12 MHz crystal and
the watchdog, which uses the existing mstar,msc313e-wdt compatible.

Signed-off-by: Emfox Zhou <emfox@debian.org>
---
 MAINTAINERS                          |  7 +++
 arch/arm64/Kconfig.platforms         | 12 ++++
 arch/arm64/boot/dts/Makefile         |  1 +
 arch/arm64/boot/dts/mstar/Makefile   |  1 +
 arch/arm64/boot/dts/mstar/m7642.dtsi | 88 ++++++++++++++++++++++++++++
 5 files changed, 109 insertions(+)
 create mode 100644 arch/arm64/boot/dts/mstar/Makefile
 create mode 100644 arch/arm64/boot/dts/mstar/m7642.dtsi

diff --git a/MAINTAINERS b/MAINTAINERS
index 108f16c465a4..cd359b1797ce 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -3340,6 +3340,13 @@ F:	drivers/watchdog/msc313e_wdt.c
 F:	include/dt-bindings/clock/mstar-*
 F:	include/dt-bindings/gpio/msc313-gpio.h
 
+ARM/MSTAR M7642 TV SoC SUPPORT
+M:	Emfox Zhou <emfox@debian.org>
+L:	linux-arm-kernel@lists.infradead.org (moderated for non-subscribers)
+S:	Maintained
+F:	arch/arm64/boot/dts/mstar/m7642-ffalcon-65s*
+F:	arch/arm64/boot/dts/mstar/m7642.dtsi
+
 ARM/NOMADIK/Ux500 ARCHITECTURES
 M:	Linus Walleij <linusw@kernel.org>
 L:	linux-arm-kernel@lists.infradead.org (moderated for non-subscribers)
diff --git a/arch/arm64/Kconfig.platforms b/arch/arm64/Kconfig.platforms
index c52dc955df5f..31a7e6ae5c98 100644
--- a/arch/arm64/Kconfig.platforms
+++ b/arch/arm64/Kconfig.platforms
@@ -309,6 +309,18 @@ config ARCH_MA35
 	help
 	  This enables support for the ARMv8 based Nuvoton MA35 series SoCs.
 
+config ARCH_MSTAR
+	bool "MStar TV SoCs"
+	help
+	  This enables support for MStar TV SoCs, now part of MediaTek.
+
+	  These are arm64 television SoCs with Cortex-A73 cores and the usual
+	  ARM peripherals: a GIC-400, the architected timer and 8250 UARTs
+	  behind a register window with an eight-byte stride.
+
+	  Currently covers the m7642, which MediaTek markets as the MT9652,
+	  and the boards built on it.
+
 config ARCH_NPCM
 	bool "Nuvoton NPCM Architecture"
 	select PINCTRL
diff --git a/arch/arm64/boot/dts/Makefile b/arch/arm64/boot/dts/Makefile
index f2d7cd6eb569..249fa47789f1 100644
--- a/arch/arm64/boot/dts/Makefile
+++ b/arch/arm64/boot/dts/Makefile
@@ -26,6 +26,7 @@ subdir-y += lg
 subdir-y += marvell
 subdir-y += mediatek
 subdir-y += microchip
+subdir-y += mstar
 subdir-y += nuvoton
 subdir-y += nvidia
 subdir-y += qcom
diff --git a/arch/arm64/boot/dts/mstar/Makefile b/arch/arm64/boot/dts/mstar/Makefile
new file mode 100644
index 000000000000..f66554cd5c45
--- /dev/null
+++ b/arch/arm64/boot/dts/mstar/Makefile
@@ -0,0 +1 @@
+# SPDX-License-Identifier: GPL-2.0
diff --git a/arch/arm64/boot/dts/mstar/m7642.dtsi b/arch/arm64/boot/dts/mstar/m7642.dtsi
new file mode 100644
index 000000000000..fd37537bdf3b
--- /dev/null
+++ b/arch/arm64/boot/dts/mstar/m7642.dtsi
@@ -0,0 +1,88 @@
+// SPDX-License-Identifier: (GPL-2.0+ OR MIT)
+
+#include <dt-bindings/interrupt-controller/arm-gic.h>
+
+/ {
+	compatible = "mstar,m7642";
+	#address-cells = <2>;
+	#size-cells = <2>;
+	interrupt-parent = <&gic>;
+
+	psci {
+		compatible = "arm,psci-0.2";
+		method = "smc";
+	};
+
+	cpus {
+		#address-cells = <1>;
+		#size-cells = <0>;
+
+		cpu0: cpu@0 {
+			device_type = "cpu";
+			compatible = "arm,cortex-a73";
+			reg = <0x0>;
+			enable-method = "psci";
+		};
+
+		cpu1: cpu@1 {
+			device_type = "cpu";
+			compatible = "arm,cortex-a73";
+			reg = <0x1>;
+			enable-method = "psci";
+		};
+
+		cpu2: cpu@2 {
+			device_type = "cpu";
+			compatible = "arm,cortex-a73";
+			reg = <0x2>;
+			enable-method = "psci";
+		};
+
+		cpu3: cpu@3 {
+			device_type = "cpu";
+			compatible = "arm,cortex-a73";
+			reg = <0x3>;
+			enable-method = "psci";
+		};
+	};
+
+	gic: interrupt-controller@16001000 {
+		compatible = "arm,gic-400";
+		reg = <0x0 0x16001000 0x0 0x1000>,	/* GICD */
+		      <0x0 0x16002000 0x0 0x2000>;	/* GICC */
+		interrupt-controller;
+		#interrupt-cells = <3>;
+	};
+
+	timer {
+		compatible = "arm,armv8-timer";
+		interrupts = <GIC_PPI 13 (GIC_CPU_MASK_SIMPLE(4) | IRQ_TYPE_LEVEL_LOW)>,
+			     <GIC_PPI 14 (GIC_CPU_MASK_SIMPLE(4) | IRQ_TYPE_LEVEL_LOW)>,
+			     <GIC_PPI 11 (GIC_CPU_MASK_SIMPLE(4) | IRQ_TYPE_LEVEL_LOW)>,
+			     <GIC_PPI 10 (GIC_CPU_MASK_SIMPLE(4) | IRQ_TYPE_LEVEL_LOW)>;
+	};
+
+	/* The 12 MHz crystal. */
+	xtal: clock-12m {
+		compatible = "fixed-clock";
+		#clock-cells = <0>;
+		clock-frequency = <12000000>;
+		clock-output-names = "xtal";
+	};
+
+	watchdog: watchdog@1f006000 {
+		compatible = "mstar,msc313e-wdt";
+		reg = <0x0 0x1f006000 0x0 0x40>;
+		clocks = <&xtal>;
+	};
+
+	uart0: serial@1f201300 {
+		compatible = "ns16550a";
+		reg = <0x0 0x1f201300 0x0 0x100>;
+		clock-frequency = <123000000>;
+		reg-shift = <3>;
+		reg-io-width = <4>;
+		interrupts = <GIC_SPI 0 IRQ_TYPE_LEVEL_HIGH>;
+		status = "disabled";
+	};
+};
