Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797029382;
	b=haqM81WtgiGuscWLgwsSX72ujmhj91ce5BGeBG3eyTqOESbKUnHqBRyp/tNc+StwuOFJ
	 3pjENZgE2P5zHEzza/OFgTQ/uHD9E/4D3r/Pv22I7uWGp8mVQeSoH7Y4V8qsb1hVTlGvk
	 dhyda6Ted+QWRulUZ9J7gnIt1ZkdAAQFb/EJ4gTAtFFMlVJw9S0awBGTnDlAoGw390sIM
	 ncWZ4flbTn+zSRlQerom/rogfCO52/jXhJ0eRKCWDbk8fyOHmaqO/11DR4iods1+LkYVJ
	 XRhTHGiAFoQHBCW+Iyb2YLKr4WUAIwF7Nb52civvYT7xbwqLawcNAfXqGC1LrT7X6UA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797029382;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/2xy0AEwvWoOxA5aoACu8WHm2IoU5VIjjpuTcZCSbKg=;
	b=1R2G0aP0W7roG2XLYucOx7EO3ca48+XJGKWqL/dtlAbpGciYNgEM4vbEDb+tXl3Y7b6n
	 6yScQGLiDyWi1neLWNmF69EjhiA4bvBeztz0+VHVJLDYz2afjiG3OWgfCrD720kO2Z/Wu
	 QhJebDovgNzz3DFPaqrax0gAThOebWEcB7Y4LJY4oSZjkuLOCwQSN6TAaQC/ku4OYHPyo
	 Nld311ztOZRcXicNrcw3+1JHNtg6PcjyygTXhAF5hJ60cuMlrcbCCEgSz458VvwZ6owd1
	 /xM5Mu0u5CfXyXozOYlK7/OuOjCkLVNZ9YIuecAubpRThO+BU88abxeYCmUFMxVMjDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Kt/IYaSa";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07777606A31A;
	Fri, 11 Dec 2026 22:49:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Kt/IYaSa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 62C731F01563;
	Fri, 11 Dec 2026 22:49:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797029381;
	bh=/2xy0AEwvWoOxA5aoACu8WHm2IoU5VIjjpuTcZCSbKg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Kt/IYaSaSFv4C/p7RnEsAfEKPRqsWxt4KCuDkgrQg3N+SDP9ONqq9nTAEZJfzcnpZ
	 2UllXFsnZtpnMRKksd8cZH5gLaY8EoLoCOAk3X2w9iXNiWPTV2nB7gmw6y4WwrftyL
	 5goj4fWKxzBjZWCVTXQDWKBFjBrj2crUPCbWp8rYn5btJSxjtJi898ZRixEv5wibfP
	 bbp/AEBSrP9A4llKxOFsG+lyRps/Imvnpy4Deyyu7WHeIn9Ws0c+PL1q3E/et6KRk/
	 HX0XBojLzaasX4IloV0cd49xFwn1dLbhCOPdW4zT9AY6idkRKm4eMTiWz5FwIRGiVp
	 W/n9uSDqdsC8w==
Message-ID: <sashiko-outbox-264699@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 3/4] arm64: dts: hisilicon: hi3798cv200: Add watchdog
 node
Reply-To: sashiko-reviews@lists.linux.dev
To: "David Yang" <mmyangfl@gmail.com>, linux-watchdog@vger.kernel.org
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261211223853.1543818-4-mmyangfl@gmail.com>
References: <20261211223853.1543818-1-mmyangfl@gmail.com>
 <20261211223853.1543818-4-mmyangfl@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-watchdog@vger.kernel.org
List-Id: <linux-watchdog.vger.kernel.org>
List-Post: <mailto:linux-watchdog@vger.kernel.org>
List-Help: <mailto:linux-watchdog+help@vger.kernel.org>
List-Subscribe: <mailto:linux-watchdog+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-watchdog+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-watchdog+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 22:49:40 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] arm64: dts: hi3798cv200 watchdog0 uses ungated HISTB_OSC_CLK
  without reset
- [Low] arm64: dts: hi3798cv200: watchdog0 disabled with no board
  dependencies
--

commit 94d8d9b3d3396efd3e600a9cff5c64b2e813bbe7
Author: David Yang <mmyangfl@gmail.com>

arm64: dts: hisilicon: hi3798cv200: Add watchdog node

This commit adds the watchdog0 node to hi3798cv200.dtsi for the HiSilicon
STB watchdog driver.

> diff --git a/arch/arm64/boot/dts/hisilicon/hi3798cv200.dtsi b/arch/arm64/=
boot/dts/hisilicon/hi3798cv200.dtsi
> index e5010c9d4c392..c0fd60665b8e1 100644
> --- a/arch/arm64/boot/dts/hisilicon/hi3798cv200.dtsi
> +++ b/arch/arm64/boot/dts/hisilicon/hi3798cv200.dtsi
> @@ -254,6 +254,14 @@ range: gpio-range {
>  			};
>  		};
> =20
> +		watchdog0: watchdog@8a2c000 {
> +			compatible =3D "hisilicon,hi3798cv200-wdt";
> +			reg =3D <0x8a2c000 0x1000>;
> +			interrupts =3D <GIC_SPI 29 IRQ_TYPE_LEVEL_HIGH>;
> +			clocks =3D <&crg HISTB_OSC_CLK>;

[Severity: Medium]
Does WDG0 on Hi3798CV200 have a CRG clock gate or soft reset that should
be wired here instead of HISTB_OSC_CLK?

HISTB_OSC_CLK in drivers/clk/hisilicon/crg-hi3798cv200.c is an always-on
24 MHz fixed-rate clock with no gate bit, so clk_enable() in
histb_wdt_start() and histb_wdt_restart() is a no-op and no reset is
deasserted.

On the sibling hix5hd2 SoC, which shares the same 0xf8a2c000 base, GIC
SPI 29, and CRG register layout for other peripherals, WDG0 has a gate
and soft reset at CRG offset 0x178:

drivers/clk/hisilicon/clk-hix5hd2.c:hix5hd2_gate_clks[] {
...
	/* wdg0 */
	{ HIX5HD2_WDG0_CLK, "clk_wdg0", "24m",
		CLK_SET_RATE_PARENT, 0x178, 0, 0, },
	{ HIX5HD2_WDG0_RST, "rst_wdg0", "clk_wdg0",
		CLK_SET_RATE_PARENT, 0x178, 4, CLK_GATE_SET_TO_DISABLE, },
...
}

If Hi3798CV200 retains a CRG gate or reset for WDG0 and firmware leaves it
gated or in reset, MMIO writes in histb_wdt_arm() will fail or fault.
If the TRM confirms a gate or reset, it should be exposed in
crg-hi3798cv200.c and wired up here and in histb_wdt.c.

> +			status =3D "disabled";

[Severity: Low]
Should status =3D "disabled" be omitted on watchdog0?

All of its resources (MMIO region, GIC SPI 29, and internal CRG clock) are
self-contained within the SoC with no board-level dependencies, and
hi3798cv200-poplar.dts (the only in-tree board DTS including this file)
does not enable &watchdog0, so the driver will never probe.

Other HiSilicon SoC DTSIs such as hi3660.dtsi leave on-chip watchdog nodes
enabled by default, and histb_wdt_probe() does not arm the watchdog at
probe time.  If per-board opt-in is intentional, &watchdog0 should be
enabled in hi3798cv200-poplar.dts.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211223853.1543=
818-1-mmyangfl@gmail.com?part=3D3
