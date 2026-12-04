Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796407848;
	b=x/CXFMOe2ozjjQBif0GTRwaTagqWn1k1IqPEAaIOpC0PkraRIu+/q9f+5WgNlQl53SRZ
	 CfFT6tXfOMgv3i/Q2C6HxMtWpvKo2jf1fNFBSyRJNXrt3TgHR2jiiRZdRAxoxvDDouNbM
	 9ssXTIQuEA52EfEP2pwsNY18tet3Lv5BJHENx1SSKQbxL0lHBBEahXm+l2wWWz9VScQy4
	 WL5Nxl3L65Lz78/fZimKBpe/SK4DhgfZxzkpWBEnChfXAGIDW6geWucBLofJsACt/xVZ4
	 1WabCNT0Q9VlKeYwUX1swJ1oBqB1qsmlhpV23FaeeprigHC/RbYi4jcqwBT81PyfyAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796407848;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=c8zSS7WAnunSYxtyKZaE2k8CKB4kY4c6YGo8AUledB8=;
	b=3kT2G+othUJjb0jGfbnplPw/9zO5Tr1nyjoJHZ0nFC17O50FCsVS2btbrWu7e7YxuClz
	 i3DxaDQEhAodU5eHyToRFGSsxD0x5udkiXSc2s+tnyryKuYvaBodvcPsDKcY1df5m2GwK
	 BpoOy0QXgwv8v0PdEANOMvPGZ29L/lbHksOxQuiS3c7ti9+eTNitgszh9X4Gwvk5WPkMz
	 wquqEZWE65rgfEasVcwS8dgXR3Q2oalp8rbkAVLgE1I6y4qXnXYZ8isnrLVbdJPqUzXKV
	 0imFGl+Wi3QNnmT6JZAoGLtENHNF9lZXXiDeU1Q3lsio7VuSVC2KqKt/2HQ3RqK36Lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jCcY4t9y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EFF0606A6B5;
	Fri,  4 Dec 2026 18:10:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jCcY4t9y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DEAAE1F0093B;
	Fri,  4 Dec 2026 18:10:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796407848;
	bh=c8zSS7WAnunSYxtyKZaE2k8CKB4kY4c6YGo8AUledB8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jCcY4t9y6tstB5a3gCb1v2LuZF/obQOePVyPxu4cAY9zoH57dAUW+UxJhSgMOoqrw
	 0GGNMZwXjhc9mC19NtaNGGWqS9uPC75L4bQ7eHeI2jzix6G3EbAUHWMdGduC7puz2M
	 BcR+kL5Y1rUmGw1DKVWeX8EQ5MxkDzSbch9VhB+IsqPXM1mNQHU6fnkALAmadvVpbv
	 5p0E/BFbRZtAZm0kki5yPHsc/0hqHOHJiL90rLZ8rjZcmZHWq1xx+zDDFob4FYqqKP
	 xT2haWuJ0uhSibH23TNquDs7+57dKmkbcKpX+PoWpp4y6UQecfrv3E9W/ErWYuGUqN
	 Lz3RqWAHuJ7EQ==
Message-ID: <sashiko-outbox-250386@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/3] arm64: dts: exynos: exynos7885: Add the watchdog
Reply-To: sashiko-reviews@lists.linux.dev
To: "Paul Menzel" <pmenzel@molgen.mpg.de>
Cc: linux-watchdog@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261204174814.453359-4-pmenzel@molgen.mpg.de>
References: <20261204174814.453359-1-pmenzel@molgen.mpg.de>
 <20261204174814.453359-4-pmenzel@molgen.mpg.de>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 18:10:47 +0000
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
- [Medium] arm64: dts: exynos7885: WDT_CLUSTER1 modeled as non-clustered
  watchdog
--

commit a9c7981ceded4bfc80d353124edf3ebc40ceb060
Author: Paul Menzel <pmenzel@molgen.mpg.de>

arm64: dts: exynos: exynos7885: Add the watchdog

This commit adds the watchdog node at 0x10060000 to the Exynos7885 SoC
device tree, disabled by default.

> diff --git a/arch/arm64/boot/dts/exynos/exynos7885.dtsi b/arch/arm64/boot=
/dts/exynos/exynos7885.dtsi
> index 6b994b487107e..24711ea9467de 100644
> --- a/arch/arm64/boot/dts/exynos/exynos7885.dtsi
> +++ b/arch/arm64/boot/dts/exynos/exynos7885.dtsi
> @@ -222,6 +222,17 @@ cmu_peri: clock-controller@10010000 {
>  				      "dout_peri_usi2";
>  		};
> =20
> +		watchdog: watchdog@10060000 {
> +			compatible =3D "samsung,exynos7885-wdt";
> +			reg =3D <0x10060000 0x100>;
> +			interrupts =3D <GIC_SPI 233 IRQ_TYPE_LEVEL_HIGH>;
> +			clocks =3D <&cmu_peri CLK_GOUT_WDT1_PCLK>, <&oscclk>;
> +			clock-names =3D "watchdog", "watchdog_src";
> +			samsung,syscon-phandle =3D <&pmu_system_controller>;
> +
> +			status =3D "disabled";
> +		};

[Severity: Medium]
Should watchdog@10060000 include samsung,cluster-index =3D <1> and use the
watchdog_cl1 label instead of modeling WDT_CLUSTER1 as a non-clustered
watchdog?

Exynos7885 has two CPU clusters, and clk-exynos7885.c defines gates for
both cluster watchdogs (CLK_GOUT_WDT0_PCLK and CLK_GOUT_WDT1_PCLK).
Other multi-cluster Exynos SoCs like Exynos850 pair watchdog_cl0 and
watchdog_cl1 with samsung,cluster-index in s3c2410_get_wdt_drv_data().

Unless WDT_CLUSTER0 is unusable by Linux on Exynos7885, omitting
samsung,cluster-index here locks in a non-clustered DT ABI.  Enabling
WDT_CLUSTER0 later under samsung,exynos7885-wdt would then need fallback
quirks in s3c2410_wdt.c to avoid breaking existing DTBs.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204174814.4533=
59-1-pmenzel@molgen.mpg.de?part=3D3
