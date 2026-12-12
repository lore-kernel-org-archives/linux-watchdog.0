Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797113152;
	b=qkxHahYh9kCdAOyLowZUGYMaO0y1CiPKtxgVbNKnPdHQzFMmmu5YyNDYePlNQF6u6Ys/
	 K1V+YuI7z//ZfwVC9U/qARPRHaQAf1YEQEg5/BFIlixK6KOzab78SxOMLERzhC/vtxKDy
	 67cbmx2Qf09dIMwx/vA2OirJqDpI76rX4LeNluKeLUyIftH8Ocq2elsHRG1LClH7+N0j1
	 tJoFvLn6OQwpL1rKLAmlfIurPQL+wdHuVPg0gMbevH9MD8RKEMGA7SijseoIlkuM7JudG
	 uvRnRiFQbaEgI0BjxwanvusbTWdPuqzJP+fNq16Iwzvtd+LA/yEk8ODNTjGZUx1Xa3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797113152;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=fpN66z8r4Wnp2wXlu83fZiKxavdiOKBZaBl0ZxQ+/io=;
	b=V/Y0I1AtlzyFkQRHLKWgb/9YtMd3bXnPHSHeLLUyqb+TBOY20PeXEAj+IlLa42hb7aZ9
	 CRbDuXFu3kz373Qo3DrBv2AEqTFNDATGn+wYfBUhseqAp+Cj+W0yo6dqQmeIgZQh1aa1U
	 /3r7roAUjIKyG/XJbhuMN/1VcT8XN8C74p6sqNfG7AfU70+C9abHnB5KiRlbsMs1t7xif
	 Vm1BlMsoUbpQC55YeBnMDw545P8yrmdgF3jmIPaEWWeWxz50oMjHxjWff4yTLnJcE2QZ9
	 dYMOIUz+oaF3yfkOzi/aV+0VRJVmEYaAeYlS5YaFfD4YyaPUxfUX1xzFRA/371pZ3Eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cbKodLsC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66FA7606A31A
	for <linux-watchdog@vger.kernel.org>; Sat, 12 Dec 2026 22:05:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cbKodLsC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D6F841F01562;
	Sat, 12 Dec 2026 22:05:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797113152;
	bh=fpN66z8r4Wnp2wXlu83fZiKxavdiOKBZaBl0ZxQ+/io=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cbKodLsCQsij5Yrxt3f2edT3MT7faQOC5dq7RlY3vRBBN2FK3IYMa8aV01AOKAiEm
	 Ei/ixKKQ/rpQO2UMobQpEU2fna/sz871+7s9MULzxIzypSEN/4T3WBJS5EiTXLuLK9
	 5yas7ENgayeW15TO6sLqIEayDEXUKNDIl+26OmxNGBU3+dy160oG/6B6YYHGvBWZGy
	 Vyoa+zWQzI7PIOX0n+ycCSc9t6yUvRcEs3sUucFXGjRPeNFFuUpOyEUL6CeBwnUZHH
	 W+3VxpAj9uw14miQuTbZ2UtRNcdx0XdCN2Yem87yvr1LqQHrBagvDXzn1qQuIEaAkC
	 OrJDfTFRhKGpQ==
Message-ID: <sashiko-outbox-266065@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 3/5] watchdog: booke_wdt: convert the timeout with
 the time base frequency
Reply-To: sashiko-reviews@lists.linux.dev
To: "Rosen Penev" <rosenp@gmail.com>
Cc: linux-watchdog@vger.kernel.org
In-Reply-To: <20261212215204.66788-4-rosenp@gmail.com>
References: <20261212215204.66788-1-rosenp@gmail.com>
 <20261212215204.66788-4-rosenp@gmail.com>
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
Date: Sat, 12 Dec 2026 22:05:51 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] watchdog: booke_wdt default timeout still bound to hardware
  period indices
--

commit 97e77700d0121da978e594980f841c925484eeef
Author: Rosen Penev <rosenp@gmail.com>

watchdog: booke_wdt: convert the timeout with the time base frequency

This commit converts between seconds and hardware watchdog periods using
ppc_tb_freq on both e500 and 4xx, and sets max_hw_heartbeat_ms so the
watchdog core handles timeouts longer than the longest hardware period.

> diff --git a/drivers/watchdog/booke_wdt.c b/drivers/watchdog/booke_wdt.c
> index 1c8861ebfc09b..769e5a99f6d69 100644
> --- a/drivers/watchdog/booke_wdt.c
> +++ b/drivers/watchdog/booke_wdt.c

[ ... ]

> @@ -275,10 +293,17 @@ static int __init booke_wdt_init(void)
>  			booke_wdt_dev.bootstatus =3D WDIOF_CARDRESET;
>  	}
> =20
> +	if (booke_wdt_period < MIN_WDT_PERIOD ||
> +	    booke_wdt_period > MAX_WDT_PERIOD) {
> +		pr_warn("invalid booke_wdt_period %d, using %d\n",
> +			booke_wdt_period, CONFIG_BOOKE_WDT_DEFAULT_TIMEOUT);
> +		booke_wdt_period =3D CONFIG_BOOKE_WDT_DEFAULT_TIMEOUT;
> +	}
> +
> +	booke_wdt_dev.max_hw_heartbeat_ms =3D MAX_HW_HEARTBEAT_MS;
>  	booke_wdt_set_timeout(&booke_wdt_dev,
> -			      period_to_sec(booke_wdt_period));
> +			      max(period_to_sec(booke_wdt_period), 1U));
>  	watchdog_set_nowayout(&booke_wdt_dev, nowayout);
> -	booke_wdt_dev.max_timeout =3D MAX_WDT_TIMEOUT;
>  	if (booke_wdt_enabled)
>  		booke_wdt_start(&booke_wdt_dev);

[Severity: Medium]
As reported by Guenter Roeck on v4 [1], should booke_wdt_period and
CONFIG_BOOKE_WDT_DEFAULT_TIMEOUT still be restricted to hardware period
indices once max_hw_heartbeat_ms is set?

With max_hw_heartbeat_ms enabled, the watchdog core supports virtual timeou=
ts
up to UINT_MAX / 1000 seconds, so the default timeout is no longer bound by
hardware capabilities and would normally be a constant such as 30 or 60
seconds.

On an 800 MHz 4xx system, periods 0 through 2 truncate to 0 seconds, get
clamped to 1, and round up to period 3 (10 seconds), so all four allowed
values collapse to 10 seconds while longer virtual defaults are rejected.

The Kconfig range and defaults for CONFIG_BOOKE_WDT_DEFAULT_TIMEOUT and the
booke_wdt_period comment would also need to be updated for a virtual timeou=
t.

[1] https://lore.kernel.org/r/4e8be65c-be34-462d-aadd-1b223049cdcc@roeck-us=
.net

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212215204.6678=
8-1-rosenp@gmail.com?part=3D3
