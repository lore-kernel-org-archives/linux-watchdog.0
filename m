Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439564;
	b=CvLJm4IdggmJih410biS1e5ZzvrZrA4IQvPQaHqmVpSZsXLdhbnVOViwT0XDqnBPc9Ol
	 G1KynRHusJPrluBUevQHc/yGjH8HFXCGEyUnZ8bKOQbHyppcsq4GqiEkyrLSmsfW/1W4F
	 RJoEmBlBHVxmmldSNDh3EyE5fT6YvSshwEeAfwL+fMzWC63eNVmmF4Ator8PFh8Gfsnub
	 MEREDnhA5ZjDZSmn1yxm48kAEXPSuWkZ4p7FwCNamCbxyUY4y7JLfpTJyTStt5t/WNi+K
	 02KH+6kgwsWh/jgMTZrb2aSLESCWYcJfFtC7a5Guw+Nwsc9WbFvj15eS6EUQX+7Dddw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439564;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=iROqRzXKdL+QXeNb0l3kskmU0C2bYXmqiUczZMvjMVI=;
	b=wcIR/96Jat5wVtosf8o9Wp71PSzK6s1bhdf7T4MTs6gv2TEJP34Jf8BYXQA734WkiGzo
	 0K+EwGV3+A/QKldpSsPq1n6qg/0/lZbmxmeIOUo638tqfu5+IlXsPpKgAqSGFV3Dn5yJZ
	 wCml7TeFpE/lkyGqot6BnVO5gK8C7zxxK4xl3xEwWX6pNrIyCJRk9YWpLIXmD8BoHNE9t
	 MVyq8kxZ5c2ffYsMkIGZCROCQuVftfv/Ecpm4UMS9wVjXKbmd9GAajaBdovq0EQG3Sgl/
	 9r1qRCJvsQ8LtpwYaQlFZdOnhNi0ZJ34XGq0ycat1f5z4kS/LdsNvJ4GqnJKJbooXsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="k3z/Iy6g";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BD74606A31D
	for <linux-watchdog@vger.kernel.org>; Wed, 16 Dec 2026 16:46:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k3z/Iy6g
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DA69D1F01562;
	Wed, 16 Dec 2026 16:46:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797439564;
	bh=iROqRzXKdL+QXeNb0l3kskmU0C2bYXmqiUczZMvjMVI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=k3z/Iy6gYmPtshY/Uf2g3v8LptbKSlGNcl76KWkfgTSPiMqNGjx2E3KBOUbU7cwZ+
	 1c11FzzrkGklgAOvNFxyhavLNhfPqJds/3xI/gPNm2F9ddctYSdzpxMJ5xMp0FKKji
	 R4dJtInJ08TRcZdJWxrB2opWmkCZ8tn8FS6JZjTTT49fvAZO6QACqkn4votCo20OxQ
	 vhPql17d0X8s/mzVKN8uI8ptU1KU2X83eSpP3BvuYy4OTB1wlrVQHdKEbPuAIdmzxe
	 ZoPQOyqFVaTpVwmfN9pk1ilLpYauMGkde0+I36XRnCl6AqOgCwSkHK9r/VM0z3anuR
	 4rRZ2Y7kFAHPw==
Message-ID: <sashiko-outbox-273518@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/2] watchdog: renesas_wwdt: add support for R-Car
 Gen5 SoCs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Wolfram Sang" <wsa+renesas@sang-engineering.com>
Cc: linux-watchdog@vger.kernel.org
In-Reply-To: <20261216163820.25441-6-wsa+renesas@sang-engineering.com>
References: <20261216163820.25441-4-wsa+renesas@sang-engineering.com>
 <20261216163820.25441-6-wsa+renesas@sang-engineering.com>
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
Date: Wed, 16 Dec 2026 16:46:03 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] watchdog: renesas_wwdt: unchecked NULL from
  of_device_get_match_data()
--

commit 7ce32a798ffe1ef676576f767f5e2502d4ba7900
Author: Wolfram Sang <wsa+renesas@sang-engineering.com>

watchdog: renesas_wwdt: add support for R-Car Gen5 SoCs

This commit adds R-Car Gen5 support to the Renesas WWDT driver by using
OF match data to skip requesting the error interrupt on Gen5 SoCs.

> diff --git a/drivers/watchdog/renesas_wwdt.c b/drivers/watchdog/renesas_w=
wdt.c
> index b250913c349ac..a2d82f5de178a 100644
> --- a/drivers/watchdog/renesas_wwdt.c
> +++ b/drivers/watchdog/renesas_wwdt.c

[ ... ]

> @@ -97,6 +102,7 @@ static int wwdt_probe(struct platform_device *pdev)
>  		return -EINVAL;
> =20
>  	wdev =3D &priv->wdev;
> +	of_data =3D of_device_get_match_data(dev);
> =20
>  	val =3D readb(priv->base + WDTA0WDTE);
>  	if (val & WDTA0RUN)
> @@ -115,7 +121,7 @@ static int wwdt_probe(struct platform_device *pdev)
>  	wdev->timeout =3D DIV_ROUND_UP(wdev->max_hw_heartbeat_ms, 1000);
>  	watchdog_set_nowayout(wdev, true);
> =20
> -	if (!(val & WDTA0ERM)) {
> +	if (of_data->has_real_err_irq && !(val & WDTA0ERM)) {
>  		ret =3D platform_get_irq_byname(pdev, "error");
>  		if (ret < 0)
>  			return ret;

[Severity: Medium]
Can of_data be NULL here?

of_device_get_match_data() returns NULL if the device is bound without
matching of_match_table (for example via sysfs driver_override), causing
a NULL pointer dereference on of_data->has_real_err_irq.  Checking
!of_data and returning -ENODEV avoids this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216163820.2544=
1-4-wsa+renesas@sang-engineering.com?part=3D2
