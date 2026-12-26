Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=82.195.75.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798296683;
	b=fPeho+cDnvHtVMZ2cqmbQeZygGp3oY15nmz5oPKPxrKpFxH02ltscYy35QDIWZ4F1CqX
	 jHQiHVyHxstQBlyvpVK2gizuLQpbyoAbYAtaAZBs/sZru+/vahfgHpi+Ecbvay85gES4Q
	 pidFyLAQiiQsr8ZaksnH2NJ5/9XlIM45ydtJU7uAdyg3RqWl38UdrzsTdIK7g1UdHRub1
	 pHHFGEPr0nuO0k1KiI5jgf0OXABKJjQADlUxd1w9WYyc8Z/e5O2EELUNA/6V/09UqRtcg
	 papEviq4KfYx1o6BXWP9qgi+Jol2Wr3DdzBjCm0IiQsDT1WQtQWzmp2i6AvjkdXpAmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798296683;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Debian-User;
	bh=avjVvrPSVGjFL+itLKc8TJmWBXa9Vux/jDoI3837Tw8=;
	b=xZ4tI0S8djFKuWt6I6LfchCB1PkSKeIv0EnDv7v85GqoiBgEunoKbAaFkQDGSWpeqG/t
	 bjp3zQYbIBWPs7Pc3XoPhA6mhE8lN66BIJOfVoGRwLuP+QPBUsYUcBBNPIX/7O+zBydM2
	 STafzXveFluJBywG58tnbuHucoJEskjPYtIOFv+oh5TygGJeRmAeweKb5nQMrCDDDNprI
	 g124WzH528ERet6pYEnD6RrhTXfQ0I+n0RDD1XvNC0FGD/OsqmBRqflpxRL6SBPq9K8Ab
	 0wsK2ImfJBJXUvTnrRqJRhfsta2iZqJZbIuGOWL63CljLd4XsmbNTpDi82a+kT18OKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=debian.org;
	spf=pass smtp.mailfrom=debian.org;
	dkim=pass header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b="RX/soTZW";
	arc=none smtp.remote-ip=82.195.75.108
Received: from stravinsky.debian.org (stravinsky.debian.org [82.195.75.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60E61606A31A;
	Sat, 26 Dec 2026 14:51:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60E61606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=debian.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=debian.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b=RX/soTZW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=debian.org;
	s=smtpauto.stravinsky; h=X-Debian-User:Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=avjVvrPSVGjFL+itLKc8TJmWBXa9Vux/jDoI3837Tw8=; b=RX/soTZWvhdUBBx9ndoFcW86B9
	Q8IibWSomCfu81JSeaqnUxCpZSuggjFDymsebATlllnGNL2/o6sUQgtm7ufHVIzXuX9qvkhx//b3P
	aKdMMm+99sHq7XXCDEPI+zzvKcllobgCJweAaRVog6c4G3+CoBzG5RBzgWlOGj5QSRATZHdtk+z8X
	JNJ+mfhUbrkad7K7cUm70BK4txlfYUD0daoOkNMls61ExrwHAU4+m4jaPPYZTC7Nh/9qjzsY9CvbP
	ruB5c4axfmM8vieeXZMLWggMbmITMDZEQpSWVfWAxHAJW/rUPYOJdT87/nNxe0xt8S8ls4Ay7Af3E
	5fpCAyBA==;
Received: from authenticated-user
	by stravinsky.debian.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256)
	(Exim 4.96)
	(envelope-from <emfox@debian.org>)
	id 1xhT79-004jDF-2l;
	Sat, 26 Dec 2026 14:51:20 +0000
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
Subject: [PATCH v4 5/5] arm64: dts: mstar: add the FFALCON 65S535D Pro
Date: Sat, 26 Dec 2026 22:50:04 +0800
Message-ID: <20261226145004.5-6-emfox@debian.org>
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

A 65 inch 4K television from FFALCON, the TCL FFALCON brand, sold in
2022. The retail box names it TCL FFALCON He6.

The bootloader does not pass a memory description, and the three memory
windows are discontiguous, so they are listed here.

Signed-off-by: Emfox Zhou <emfox@debian.org>
---
 arch/arm64/boot/dts/mstar/Makefile            |  1 +
 .../dts/mstar/m7642-ffalcon-65s535d-pro.dts   | 46 +++++++++++++++++++
 2 files changed, 47 insertions(+)
 create mode 100644 arch/arm64/boot/dts/mstar/m7642-ffalcon-65s535d-pro.dts

diff --git a/arch/arm64/boot/dts/mstar/Makefile b/arch/arm64/boot/dts/mstar/Makefile
index f66554cd5c45..ecf49c66a45c 100644
--- a/arch/arm64/boot/dts/mstar/Makefile
+++ b/arch/arm64/boot/dts/mstar/Makefile
@@ -1 +1,2 @@
 # SPDX-License-Identifier: GPL-2.0
+dtb-$(CONFIG_ARCH_MSTAR) += m7642-ffalcon-65s535d-pro.dtb
diff --git a/arch/arm64/boot/dts/mstar/m7642-ffalcon-65s535d-pro.dts b/arch/arm64/boot/dts/mstar/m7642-ffalcon-65s535d-pro.dts
new file mode 100644
index 000000000000..89299d504250
--- /dev/null
+++ b/arch/arm64/boot/dts/mstar/m7642-ffalcon-65s535d-pro.dts
@@ -0,0 +1,46 @@
+// SPDX-License-Identifier: (GPL-2.0+ OR MIT)
+/*
+ * FFALCON 65S535D Pro, a 4K television built on the MStar m7642.
+ *
+ * The bootloader does not pass a memory description, and the three windows are
+ * discontiguous, so they are spelled out here.  The first window starts at
+ * 0x20200000 and is 0x21600000 bytes; the vendor command line gives that size
+ * as LX_MEM=0x21600000 (not a base), while LX_MEM2=0x54400000,0x49600000 and
+ * LX_MEM3=0x180000000,0x40000000 are the other two (base, size) windows.
+ */
+
+/dts-v1/;
+
+#include "m7642.dtsi"
+
+/ {
+	model = "FFALCON 65S535D Pro";
+	compatible = "ffalcon,65s535d-pro", "mstar,m7642";
+
+	aliases {
+		serial0 = &uart0;
+	};
+
+	chosen {
+		stdout-path = "serial0:115200n8";
+	};
+
+	memory@20200000 {
+		device_type = "memory";
+		reg = <0x0 0x20200000 0x0 0x21600000>;
+	};
+
+	memory@54400000 {
+		device_type = "memory";
+		reg = <0x0 0x54400000 0x0 0x49600000>;
+	};
+
+	memory@180000000 {
+		device_type = "memory";
+		reg = <0x1 0x80000000 0x0 0x40000000>;
+	};
+};
+
+&uart0 {
+	status = "okay";
+};
