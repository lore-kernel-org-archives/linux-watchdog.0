Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797793283;
	b=naOMrGNXzvrHXYeEROeaovRUx77FctZPFd2L8T/gJy18lBHQgI73qQXbzEnpC0I+lCJE
	 q5dHLKq8QZ3VVG7Px0mm8XHSiV6vKGZdhnYCPvys83+VNfkFVvfUH0NpmFdtQul1pwViC
	 9Xl7Foy2+OvvUKDiluB5RIW95EDhlPtrnOfC9NYV9ZMlWoltPivNmyzYBl5LvyaGaLXfn
	 jYew1M7CJYnjbqX7n46SjRgXbt36OV0bKhEB9UUVgNYsjznCTRN5S9i2IRAp0mJL+DYyo
	 CNNXKPyyY5j6j67sIaR6tjxGHRYdn/ysh8l6ETCtgczqRNuF6EfUvy5URRj4sP8G72A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797793283;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=qRaJVxpdQo+HBlkQKwdzn+zD8pdJw9Ua9MSJtRRhpW8=;
	b=ytP4gcxU+oLCSjIDOuIffgHg8DQIvFXB+SwE+ppSXE829bgO6xm/v7cyt24cE99aNjcR
	 KpLfo0YWTU0tSVBKYfWlaLNIp45xRip3Y9vvYbl2GWLWsnybP+sEC1a8G9ApsNWJdB9Yy
	 XkrPewuWB9nT5EcPeKqcQkrnyIsFC3R4QVK1cDstHFMMkf0JheVgc30Rl/f3ZXwfAuy37
	 3jPdynUnLNysyK7JRRRGiEU7Vi/r5SShGQRdCsnfXRIjC5aWII/NPkrZ9eQjBvXewTDFD
	 Q1POzcmthZVPAmKb/+MSQ7C28jgDKCij4cQmquktXTZmIGddBi3nbs5WysDmuHXMshA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N6gq+dUQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8C94606A68C
	for <linux-watchdog@vger.kernel.org>; Sun, 20 Dec 2026 19:01:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N6gq+dUQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5797A1F00AF6;
	Sun, 20 Dec 2026 19:01:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797793283;
	bh=qRaJVxpdQo+HBlkQKwdzn+zD8pdJw9Ua9MSJtRRhpW8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=N6gq+dUQ3TlYxAeOJN4xUVtlAJtc78RcxyWBikzX5C8cW7PMzQ+KtG0m43/uPNqmA
	 7SXTNL/WafiP/j07Wjzoa8QUmZOOizZ/ZIRtc1HAMl7LcmigtMoBWIHNklW50/KZji
	 ZKH1iMLEHYb7BIYKmAj02bL1OYZIyPfdt+/9eKmX05rP5McDiTftwe8yrZIXCY2XlE
	 AR+d8FJr3zXJokPwMNx7NrviltL2b3eS3YFkVsZevi8dHHGC6CFXe53AYWPH0/Ih2r
	 5MDFmM/Xrd0ngjPfccBqNWOV1V0Qt5jrHhsuio3wwYvQc/ZSMlfsZ0+O6rSXTg+s6N
	 Ou5yyImxQ97Xw==
Message-ID: <sashiko-outbox-280632@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] watchdog: menz069_wdt: release mem region if
 registration fails
Reply-To: sashiko-reviews@lists.linux.dev
To: "Luyao Bai" <bailuyao1997@gmail.com>
Cc: linux-watchdog@vger.kernel.org
In-Reply-To: <20261220185415.3912469-1-bailuyao1997@gmail.com>
References: <20261220185415.3912469-1-bailuyao1997@gmail.com>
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
Date: Sun, 20 Dec 2026 19:01:22 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] watchdog: duplicated mcb_release_mem() cleanup in
  men_z069_probe()
--

commit 6fccaa89307c2ab17b993667d6b6a8265bbdada1
Author: Luyao Bai <bailuyao1997@gmail.com>

watchdog: menz069_wdt: release mem region if registration fails

This commit releases the MCB memory region in men_z069_probe() when
watchdog_register_device() fails so the region is not leaked on probe
failure.

> diff --git a/drivers/watchdog/menz69_wdt.c b/drivers/watchdog/menz69_wdt.c
> index 61434604f9025..523d864812ad3 100644
> --- a/drivers/watchdog/menz69_wdt.c
> +++ b/drivers/watchdog/menz69_wdt.c

[ ... ]

> @@ -130,7 +131,13 @@ static int men_z069_probe(struct mcb_device *dev,
>  	drv->wdt.parent =3D &dev->dev;
>  	mcb_set_drvdata(dev, drv);
> =20
> -	return watchdog_register_device(&drv->wdt);
> +	ret =3D watchdog_register_device(&drv->wdt);
> +	if (ret) {
> +		mcb_release_mem(mem);
> +		return ret;
> +	}
> +
> +	return 0;
> =20
>  release_mem:
>  	mcb_release_mem(mem);

[Severity: Low]
Can this reuse the existing release_mem label instead of duplicating
mcb_release_mem(mem) right above it?  Setting ret =3D -ENOMEM on the
devm_ioremap() failure path and jumping to release_mem from both error
paths would let release_mem return ret in one place.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220185415.3912=
469-1-bailuyao1997@gmail.com?part=3D1
