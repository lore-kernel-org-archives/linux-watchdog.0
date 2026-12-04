Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796407549;
	b=VcWLP89oWJBGV6kzwJKkgPUqavzTZj27jg0rNrq+0rbYBQ1yo5NGfOGm8JZTUOoBsRXV
	 F7PP+i0NgGp10T4+VciCvehZPbVFxHko6JbOUyK6jRra5zGgqX9zChAVrg5T5WKSQskVk
	 jYpk3c2YA2UJSgVpuFqOEaRZMsrYLHOU8QkLiU4VU9khmWi1A9V+KG2dQlWVEQlcREFIA
	 yyrRDB4qKrQiKp726k4TaJ16Nq3gFgLOxdF8DgiN1XTp4k7TVsmMHLBaZ8lN0ORfp7Rkl
	 SrgsoYgYQQJH89WPf7Uqq0jcZq/x5vYiOh7wMO4dTlFAa3E0vPeR2zfG4JTxeeeSZtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796407549;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=RmhsH2OwwYmREpBvGFkTrTGqlPgkRe9UuvDVYJ0WYoE=;
	b=bObDFbkZwN+hdr/LGOoASC3ris1hDtUrcD9B4sT/U4da9yUJ0Wi7p78FABB0dUI+XMro
	 Rk8PGn+URR49hMAJ7Uf+vHyi8KW0U5EXGj/+bp/cbCJg1VrWqZ19vzFlqGdV1iq0vJTUo
	 r4FflT4p9f1G2aiAr8X/JVxqoD9ZS/fS2ZKSVqpOmFyP0dB4Y8v7dto+7LdI2blIlceJ3
	 YNdC6z6yuBUzlPD5coWdf7IN6DJQUo3ca5eqVgtILelp4qyhoByGIpPPU6Rc+g7Iku2sZ
	 nMAjyWVW9Kojbo62duKC6fsihUe7NxWpSxozVEmKBJgW8KjVaB4V/tg9ilKSs8tTpGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k9Or9rto;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99561606C724;
	Fri,  4 Dec 2026 18:05:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k9Or9rto
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 37BF41F00A3F;
	Fri,  4 Dec 2026 18:05:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796407549;
	bh=RmhsH2OwwYmREpBvGFkTrTGqlPgkRe9UuvDVYJ0WYoE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=k9Or9rtofvR5Z8HRsGn4nmk3kU2Zc7CozfB+WTbp7WDKYprFUcuWFg06rYNC+iJbh
	 wDyPl9caFmcBPZHeFTCM4c03rrt5hvdymJlHXIbpTuXolP7Bta+8DrCgk9C/zBHQYd
	 cLGJC80IhuZKwpq7EjXC7IogyPJySnfebFRNO19mEqfRFl49m5GLi31noUbLG8wtuK
	 iAQL0CFkJcS2uPt0FOs29RsMpOwdXfgVaRS84BJDwxLkm7agCcFdAO163O49DR/pgo
	 h9sa0DaPdAXt4QDvRT3IgEsshzTHvPH/mwqqLhTtrEFfrYGylFrrwhz+IjKHCi0mPz
	 7F53jHSk1cyEA==
Message-ID: <sashiko-outbox-250369@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/3] dt-bindings: watchdog: samsung-wdt: Add Exynos7885
 compatible
Reply-To: sashiko-reviews@lists.linux.dev
To: "Paul Menzel" <pmenzel@molgen.mpg.de>
Cc: linux-watchdog@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261204174814.453359-2-pmenzel@molgen.mpg.de>
References: <20261204174814.453359-1-pmenzel@molgen.mpg.de>
 <20261204174814.453359-2-pmenzel@molgen.mpg.de>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 18:05:48 +0000
X-Mailing-List: linux-watchdog@vger.kernel.org
List-Id: <linux-watchdog.vger.kernel.org>
List-Post: <mailto:linux-watchdog@vger.kernel.org>
List-Help: <mailto:linux-watchdog+help@vger.kernel.org>
List-Subscribe: <mailto:linux-watchdog+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-watchdog+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-watchdog+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] dt-bindings: watchdog: exynos7885 forbids cluster-index
  despite dual WDT
--

commit c0788fce14e9a6f4b2ea477b02adbddd730042ad
Author: Paul Menzel <pmenzel@molgen.mpg.de>

dt-bindings: watchdog: samsung-wdt: Add Exynos7885 compatible

This commit adds the samsung,exynos7885-wdt compatible to the Samsung
watchdog DT binding schema, requiring samsung,syscon-phandle and two
clocks while disallowing samsung,cluster-index.

> diff --git a/Documentation/devicetree/bindings/watchdog/samsung-wdt.yaml =
b/Documentation/devicetree/bindings/watchdog/samsung-wdt.yaml
> index 37d9fc9b68f47..15314824c0703 100644
> --- a/Documentation/devicetree/bindings/watchdog/samsung-wdt.yaml
> +++ b/Documentation/devicetree/bindings/watchdog/samsung-wdt.yaml

[ ... ]

> @@ -102,6 +103,7 @@ allOf:
>            contains:
>              enum:
>                - samsung,exynos5515-wdt
> +              - samsung,exynos7885-wdt
>      then:
>        properties:
>          clocks:

[Severity: Medium]
Should samsung,exynos7885-wdt require samsung,cluster-index instead of
forbidding it?

This branch sets samsung,cluster-index: false for single-cluster
Exynos5515.  Exynos7885 has two CPU clusters in exynos7885.dtsi, and
drivers/clk/samsung/clk-exynos7885.c defines two per-cluster watchdog
gate clocks:

drivers/clk/samsung/clk-exynos7885.c:peri_gate_clks:
	GATE(CLK_GOUT_WDT0_PCLK, "gout_wdt0_pclk", "mout_peri_bus_user",
	     CLK_CON_GAT_GOUT_PERI_WDT_CLUSTER0_PCLK, 21, 0, 0),
	GATE(CLK_GOUT_WDT1_PCLK, "gout_wdt1_pclk", "mout_peri_bus_user",
	     CLK_CON_GAT_GOUT_PERI_WDT_CLUSTER1_PCLK, 21, 0, 0),

The PMU bit difference noted in the commit message (24 instead of 23)
also matches the dual-cluster layout in drivers/watchdog/s3c2410_wdt.c,
where cluster 0 uses bit 24 and cluster 1 uses bit 23.

Forbidding samsung,cluster-index prevents describing both watchdog
instances without failing dtbs_check, and making it required later would
break DT ABI compatibility.  Unless Exynos7885 truly has only one
watchdog, samsung,exynos7885-wdt belongs in the dual-cluster allOf branch.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204174814.4533=
59-1-pmenzel@molgen.mpg.de?part=3D1
