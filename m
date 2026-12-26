Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=82.195.75.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798296626;
	b=dF6/4toyo6TTYluoMy0hCluequ3zOV/XIbhEtMX1pGIg8zGpZHVXERs33ii1CDw1kx1I
	 mLzIe4W9vzLCydX8+WSWnrApnljcHjfxZXGrXk4517GLz6YsWCL8AzFRpbMZkKxb2wyWa
	 6p1FqSkjbjwCcP50XBT1CYyBAx0Bq1y7nmUcwgBTXxySAl9fa22ksbB1xWwMZMHVW3u0i
	 FSk+MaVM2ZlbUhgFS7mqlo4h4OUDQZx09J0S51q8fMfhM75ZuGsisr40TYFfuRKzLbNQv
	 S2LyeQI9YWej9ctH+5PbWvMyxvX/gBGET7xTRrF9qjXp1i7LehuC5cK3E0KXUXnSibg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798296626;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Debian-User;
	bh=T02dW5rl2BIo0FAS3Ck/orrpfjUqQDcs1YCj2b8JgB8=;
	b=yf+Y/aD3Nh1mxnqJzioc+WvujH2+sMTdnlCKSirSB68/oYrYMi02z9zzSHqwrJpMWaev
	 vLnDfiQwv3Wz2a/ksJUTaep8yoLd7uju3Jcp5mgpYXG0ut6gqM+l4CmqF7jqgoYwziVEE
	 0Pbm4+Aq0lldvG57bW+Gco/9gi1doWc8t+GtP219jj/2XEBuBXfdvl/McC0OaEu6OZFtE
	 GD0SG9AHv8zkaZ9lSonZEq54cIRgzQbiJlt+xFl+JHRj+ETDLzIvtR1kCCxT8SGjaPu7N
	 dq4pbatIeRh58LDBoB6ACmQc1gvSaj6b+zQw1lSzdgMuryA2yK+JjpM83ImYnDRxzmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=debian.org;
	spf=pass smtp.mailfrom=debian.org;
	dkim=pass header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b=LChrePIe;
	arc=none smtp.remote-ip=82.195.75.108
Received: from stravinsky.debian.org (stravinsky.debian.org [82.195.75.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3A0F606A31A;
	Sat, 26 Dec 2026 14:50:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3A0F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=debian.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=debian.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b=LChrePIe
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=debian.org;
	s=smtpauto.stravinsky; h=X-Debian-User:Content-Transfer-Encoding:MIME-Version
	:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:Content-ID:
	Content-Description:In-Reply-To:References;
	bh=T02dW5rl2BIo0FAS3Ck/orrpfjUqQDcs1YCj2b8JgB8=; b=LChrePIe+VDYMBrgGnEINlYXyl
	bfWph3r5jGr7MNdAOCKUMy0Hf1G/2a5Bcg846J7YAxriqzMlmLizq7otWg5X1+rZMLdzG5m/AodWD
	Y+EQ4cvqvCMKrXDh1vKgz4NaPsZNHKQozmtlez7zmPF6yjWKEqXmQHVUQtu7xZ/AOqgwMDtAISm0C
	7Q0IbQUy0F4WMc8n8TRSrKNePKizDSB3NYD026eUzvvAt48alHUJyfskwsPDCzSY23clfIs3J0kE9
	1I4Umh6+qTz6KWZtMXQ2PVvXIcyAR9jv46Et0c7DDWfZYlmrL8nnVTzMG0EkEvfAIBm/A7enrQeWq
	1VQuoaRQ==;
Received: from authenticated-user
	by stravinsky.debian.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256)
	(Exim 4.96)
	(envelope-from <emfox@debian.org>)
	id 1xhT69-004jBM-2G;
	Sat, 26 Dec 2026 14:50:18 +0000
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
Subject: [PATCH v4 0/5] arm64: dts: mstar: add the M7642 SoC and the FFALCON 65S535D Pro
Date: Sat, 26 Dec 2026 22:49:59 +0800
Message-ID: <20261226145004.5-1-emfox@debian.org>
X-Mailer: git-send-email 2.55.0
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

This adds arm64 support for the MStar M7642, which MediaTek sells as the
MT9652, and for the FFALCON 65S535D Pro television built on it.  The SoC
describes four Cortex-A73 cores, the GIC-400, the architected timer, the
8-byte-stride 8250 UART, the 12 MHz crystal and the watchdog; the board
describes its three memory windows and the serial console.

The watchdog is the existing MStar MSC313e block, so the existing
"mstar,msc313e-wdt" compatible is used directly and no new watchdog binding
is added.  The watchdog Kconfig dependency is included so the driver can be
built for ARCH_MSTAR.

The UART uses reg-shift = <3>; dtbs_check warns because the generic dtschema
reg.yaml currently allows only 0..2.  The value is hardware confirmed and the
8250 driver supports it.

Changes in v4:
 - add the watchdog Kconfig patch for ARCH_MSTAR
 - drop the misplaced UART0 register-stride comment from the SoC DTS
 - narrow MAINTAINERS to the M7642 and FFALCON 65S DTS files


Signed-off-by: Emfox Zhou <emfox@debian.org>

Link: https://lore.kernel.org/all/20261221175942.4-1-emfox@debian.org/
---
Emfox Zhou (5):
  dt-bindings: vendor-prefixes: add FFalcon Technology
  dt-bindings: arm: mstar: add the M7642 and the FFALCON
  watchdog: msc313e: allow building on ARCH_MSTAR
  arm64: dts: mstar: add the M7642 SoC
  arm64: dts: mstar: add the FFALCON 65S535D Pro

 .../devicetree/bindings/arm/mstar/mstar.yaml  |  6 ++
 .../devicetree/bindings/vendor-prefixes.yaml  |  2 +
 MAINTAINERS                                   |  7 ++
 arch/arm64/Kconfig.platforms                  | 12 +++
 arch/arm64/boot/dts/Makefile                  |  1 +
 arch/arm64/boot/dts/mstar/Makefile            |  2 +
 .../dts/mstar/m7642-ffalcon-65s535d-pro.dts   | 46 ++++++++++
 arch/arm64/boot/dts/mstar/m7642.dtsi          | 88 +++++++++++++++++++
 drivers/watchdog/Kconfig                      |  2 +-
 9 files changed, 165 insertions(+), 1 deletion(-)
 create mode 100644 arch/arm64/boot/dts/mstar/Makefile
 create mode 100644 arch/arm64/boot/dts/mstar/m7642-ffalcon-65s535d-pro.dts
 create mode 100644 arch/arm64/boot/dts/mstar/m7642.dtsi


base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
