Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798576515;
	b=OK+RctKs9wVFwXIfRoaagMXG2paflaw22E0FL/T1Y5X/PspFhTE2gdIX8Kg+rhF8u2ND
	 BF2TmSOJY7gyBNg5tl6IkPIg6GH+HaDiuz95nO+7+BvV0a32lQYx3rntJ2dYI8S+4u1IB
	 Mbh38a7iodL9xC0oAuM+Z3+5DMXmgXr4x92EoTi/UUs9on8cK/XYv/ytqGNjsxyHMcP4h
	 wwH/scyzN7AvRqVeHwq/6vQc6u+nI3eHkhv3GbBIM6mV3V7rBHmQXYApuxZSTdxN0SEa4
	 vyS4navFcRTbR/gar2BweQx8DQCxjBXVnwtxQBWDCAt7/U/U4LeXp8MJ++CSzJC6S3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798576515;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=8nuuoko4mBjFegJVN5u9hywiE06feMhk2Pwd4hM80zg=;
	b=xDxw7GsbGuZoc341irhEpauClxDy/eAbUo6pKBAUagrY1UctPm6GLQwmwNN5gg+HA5iH
	 Wwo1jVVRmZoj3jpcLJdvqTdUmkPkmJfuhsnDrOrNXh0oVmbDz2gnqFD44NBB8jCRKWTGF
	 L6AYKNqeC3DamLknyNmFQe0i7gYSSWxbNJks8Yk8HRZx+cdB/2dQuQ98eBlJGLgfBH1zu
	 e2HpoaVtGbVkUkJRAqYJZrb3fpI4D4UCDkWfv590bFNX7nNPwEBQDejHboWQssev642GZ
	 OxWlzsu8y7h/y6C7iQ9kVZZbGmUcsuSUDiZQJsUkGRpuWJ7rPWdF3KTUQZVnI/PnQxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i7O2cYga;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44910606A335;
	Tue, 29 Dec 2026 20:35:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i7O2cYga
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A72BA1F000D9;
	Tue, 29 Dec 2026 20:35:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798576514;
	bh=8nuuoko4mBjFegJVN5u9hywiE06feMhk2Pwd4hM80zg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=i7O2cYgaCyucDexmXjpyjC1cc0M7x4Lq4qIge+1XMzawr2rpURTLjQ3W+OIOmGro8
	 l3J3VP57bxN0ZJU9nW9uFrUc5by2m/XfwzjRsnhlx9TarRLJagokbkBZE6b9bVCIyL
	 FqwWXvxYuTTQLVVCL42AF9+VaGfc/Rz//7ZtEIp5XuAKenRyxvyEKedD2eI8GnyO4i
	 2eTW6plDIUD4kPrimIyy90RXJwyhWW2g+YtGsvm7f/hlXsM/QFr0v4u/Aw7lfRx2Ns
	 zONBcgkXlVo9GIrQauXAUb5OPsRlfT2tVMO1/sPC4yH77YtbJ471uHbDHcvK3e+RdZ
	 9IqjnyQ9n+N1A==
Message-ID: <sashiko-outbox-292066@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 11/12] arm64: dts: exynos: google: Add initial gs401 SoC
 support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Trijal Saha" <trijalsaha2012@gmail.com>
Cc: devicetree@vger.kernel.org, linux-clk@vger.kernel.org, linux-watchdog@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261229201955.731569-12-trijalsaha2012@gmail.com>
References: <20261229201955.731569-1-trijalsaha2012@gmail.com>
 <20261229201955.731569-12-trijalsaha2012@gmail.com>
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
Date: Tue, 29 Dec 2026 20:35:14 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] arm64: dts: exynos: gs401: undocumented pinctrl and
  wakeup-eint compatibles
--

commit 27f6e0125ddcb5475cf64ffb6626c3df633a3759
Author: Trijal Saha <trijalsaha2012@gmail.com>

arm64: dts: exynos: google: Add initial gs401 SoC support

This commit adds the initial device tree source files for the Google Tensor
G4 (gs401) SoC, describing its CPUs, caches, GIC, PMUs, timer, clock
controllers, watchdogs, PMU, and APM pinctrl/GPIO banks.

> diff --git a/arch/arm64/boot/dts/exynos/google/gs401.dtsi b/arch/arm64/bo=
ot/dts/exynos/google/gs401.dtsi
> new file mode 100644
> index 0000000000000..2711ca06e64bd
> --- /dev/null
> +++ b/arch/arm64/boot/dts/exynos/google/gs401.dtsi

[ ... ]

> +		pinctrl_gpio_custom_alive: pinctrl@15060000 {
> +			compatible =3D "google,gs401-pinctrl",
> +				     "google,gs301-pinctrl";
> +			reg =3D <0x15060000 0x00001000>;
> +			clocks =3D <&cmu_apm
> +				  CLK_GOUT_APM_APBIF_GPIO_CUSTOM_ALIVE_PCLK>;
> +			clock-names =3D "pclk";
> +
> +			wakeup-interrupt-controller {
> +				compatible =3D "google,gs401-wakeup-eint",
> +					     "google,gs301-wakeup-eint",
> +					     "samsung,exynos850-wakeup-eint",
> +					     "samsung,exynos7-wakeup-eint";
> +			};
> +		};

[Severity: Medium]
Are the pinctrl and wakeup-interrupt-controller compatibles here (and in
pinctrl_gpio_alive and pinctrl_far_alive) documented in the DT bindings yet?

Documentation/devicetree/bindings/pinctrl/samsung,pinctrl.yaml only accepts
a single-string compatible enum without google,gs401-pinctrl or
google,gs301-pinctrl, and disallows clocks and clock-names for compatibles
other than google,gs101-pinctrl and samsung,exynos8890-pinctrl.

Likewise, samsung,pinctrl-wakeup-interrupt.yaml neither lists
google,gs401-wakeup-eint or google,gs301-wakeup-eint nor permits a
four-element compatible array.

This breaks make dtbs_check on the gs401 board DTBs that include gs401.dtsi
and leaves these nodes without a matching driver in drivers/pinctrl/samsung=
/.
Either the pinctrl binding updates should precede this patch, or the pinctrl
nodes and gs401-pinctrl.dtsi should be deferred until those bindings land.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229201955.7315=
69-1-trijalsaha2012@gmail.com?part=3D11
