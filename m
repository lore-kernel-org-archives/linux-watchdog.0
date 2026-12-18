Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797570648;
	b=A/a7Zlu4bx0oCrI455mvwPRs+jEpxQfHkxYIIkH15BLxgQHf8j883oNtNM2SsbhIZUh3
	 jH2GOKtX94MGO9zPb9/GUk1UEJMZkFMXttqRZBD2GZhl22RbqyFHAS5WwO4BPyKmSNDUK
	 SjnzuOL8yZWVdlb/WRsULgQFxI9S17xKNK+F3+OX5+t8Cg6+qKyL1asBjxgRLOM+lutIw
	 88jY9p0dWpxiGlmqLoITFhaD7jNBAapjTe4X5HkfOwaj0jzXqtJLDYZ3DvVYU2nVhEHJT
	 ye1lQky+zTKZfnESIMSp7ZhokLuiOFxrguAepiVvr65oRwoFAG454iywlmE034E/LKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797570648;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=rjbpfy36qGAI11/3+jKKdKC8frcHpdPP1ZpezOpt1ko=;
	b=b3vMYEWcL0m9VhYp6hpRpTNDp+DPq9j7N5o0xuJp9E2mD3YjOZzgu2L3SmZJ7uBdO6wU
	 0CZ3SnxluTE9OeNkpj+HIKqpA0y9NOjoYMHddktS8ZYIKbH2ZX+iMxXvESylcuB4wEQB+
	 iuN9X3b1oC7CwuNTWuWHDFrSuP1ZAdMMkdyThumenhPFOuYUSneuKf5Cm9lKuYqkksL2E
	 03ulssgPwiV8HOLX23ZHKGhV+SaJglC4f0TfNecmfK4IfBzIpHOFpgpAh5/AP6775iH08
	 hdL23BWU46AxzS0pL3OunhQR/c1lnATD4/4oQYIZn24OLcjb4lrfaX9dUHIqBXMnrKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZAOX4uw8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C08B3606A31D;
	Fri, 18 Dec 2026 05:10:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZAOX4uw8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 18EAA1F000D9;
	Fri, 18 Dec 2026 05:10:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797570648;
	bh=rjbpfy36qGAI11/3+jKKdKC8frcHpdPP1ZpezOpt1ko=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZAOX4uw8i+YBHAsIN4foGob4+xaYsoLgIkCPbHiVBZfbK/zZxI7N4D62TpSVJzdPt
	 0praz6azMZwlNv6A6t4Y+6UTt0yrS8SRTDMpjzMAw9sNjzpwDq1N4JO0m8D26x900R
	 H6Rz0r+zn9BSfqUOkNSjf3qogdh0ugTptn6hyfo0NJv1SOw4+XNPwXRMb+kguYpoCN
	 5dQW/hnnsf+NSw//kSVZB09tdaL3KbSO0z+sAbQ6lPJWuTS6B2fNHzCZPunP4k0d64
	 4szz3SW4GL5A/pNxt0e5Lr3ZQZNk7gG7a+ytI6rIQt7bTSTiHpSuQf4h06yi1QlZ/W
	 +AP5M3/KV3koA==
Message-ID: <sashiko-outbox-276753@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 5/6] arm64: dts: mediatek: add MT6835 SoC
Reply-To: sashiko-reviews@lists.linux.dev
To: "Haipeng Lin" <jimmie.lin@gmail.com>
Cc: devicetree@vger.kernel.org, linux-watchdog@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261218-b4-mt6835-minimal-v1-5-3020a777e8e6@gmail.com>
References: <20261218-b4-mt6835-minimal-v1-0-3020a777e8e6@gmail.com>
 <20261218-b4-mt6835-minimal-v1-5-3020a777e8e6@gmail.com>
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
Date: Fri, 18 Dec 2026 05:10:47 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] arm64: dts: mediatek: mt6835 uses deprecated non-generic clock
  node names
--

commit 13497ed13087054e05b50ed415a2b78e9121023c
Author: Haipeng Lin <jimmie.lin@gmail.com>

arm64: dts: mediatek: add MT6835 SoC

This patch adds the initial devicetree for the MediaTek MT6835 SoC,
describing its CPUs, caches, idle states, clocks, GICv3, timers,
cpufreq-hw performance domains, and watchdog.

> diff --git a/arch/arm64/boot/dts/mediatek/mt6835.dtsi b/arch/arm64/boot/d=
ts/mediatek/mt6835.dtsi
> new file mode 100644
> index 0000000000000..a3e57f5e4df7c
> --- /dev/null
> +++ b/arch/arm64/boot/dts/mediatek/mt6835.dtsi

[ ... ]

> +	clk13m: fixed-factor-clock-13m {
> +		compatible =3D "fixed-factor-clock";
> +		#clock-cells =3D <0>;
> +		clocks =3D <&clk26m>;
> +		clock-div =3D <2>;
> +		clock-mult =3D <1>;
> +		clock-output-names =3D "clk13m";
> +	};
> +
> +	clk26m: oscillator-26m {
> +		compatible =3D "fixed-clock";
> +		#clock-cells =3D <0>;
> +		clock-frequency =3D <26000000>;
> +		clock-output-names =3D "clk26m";
> +	};

[Severity: Low]
Should fixed-factor-clock-13m and oscillator-26m use the preferred
clock-<freq> node names (for example clock-13m and clock-26m)?

Both Documentation/devicetree/bindings/clock/fixed-factor-clock.yaml and
Documentation/devicetree/bindings/clock/fixed-clock.yaml mark non-clock-*
node names as deprecated, and fixed-factor-clock-13m also embeds the
compatible string rather than using a generic node name.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-b4-mt6835-=
minimal-v1-0-3020a777e8e6@gmail.com?part=3D5
