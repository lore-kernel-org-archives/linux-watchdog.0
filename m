Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796986108;
	b=Vn1EZ6eOX3yXNYPN1B5GQl1f0ti2d1DDMZJqVXX+wFGjmrr2IQJcp6HGIvxVlN6vYgtl
	 a+2LWbXYF6YVjFvLSgnu6+d0oVPLLiA77Bu1TOaZ6IfSpNTFv4+o5cnl2ZOnkadG3ocG7
	 4McAElgDnuS0zE2p1FiUVIhQN2zIeXFCoKKh2dEj9qA7DorlwAqePe/XFfaBrqG++6KGZ
	 PB8mabxxo6eSp+Au5TSi+nlvOAEx7jco+OXagvG1N9fM7ruEAEJ/1WEbLijDXY9+uupKt
	 ZGL7amKA7j42v1uxBqCbq168Mp9feBoZg4KefR7XYKwjfv6l8cF1Dp8CrLGEwq2XVSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796986108;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=6kJlZvAw2wzAtars8kboERczLbzXDg15+54nYdalIAQ=;
	b=kU591EnKHL+HcUtKJYkYy2pTCKsDVQKXdiUyJhL82X29gyLRcx+DHXn4n0zic+w/dcqM
	 umQ0faXRa2lHwSbUXzZYSX70ywb8k6FMEAftlbxDfOIgzvb/u6o8bl35CREGzBWiMh9lK
	 iMx+FaZeBWCUfAgV9KWVZVebQABkvKfLO8CtoAIt+4hr9RhkefHKJ6w2XegpIvtdKReJI
	 xbvqt/+IC4Y9yKA5rrOb3nrzgPr+e2Sx02MWe3TardmwoVZgHCJutIV5jygYTGiYq7c73
	 O1kCLpPMyZ6WW5w62QN2pLO94TR5vS9a/2yUYRE2Mq0hEg78B6ujxhQgCn5Yz7kKyLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Taz/flNK";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3D8D606A327
	for <linux-watchdog@vger.kernel.org>; Fri, 11 Dec 2026 10:48:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Taz/flNK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6EB851F00A04;
	Fri, 11 Dec 2026 10:48:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796986108;
	bh=6kJlZvAw2wzAtars8kboERczLbzXDg15+54nYdalIAQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Taz/flNKmtn+4pphNUvPJ2AafZL/9iSwXB7kkUtiqVu87ZFWkD1kXV7u47yskj+aS
	 Q1JUSsPyaL0ZdyvaMz4m9YnaYB4TrCRqvijsrpsBuPaTEdEtxNEO5jcNI295wXLGsd
	 NmsH4yKs0jS+omq6zV7JbEKSMWG6TFYnajFmEKXAq0laPkNboxxL8F7moYj3URTBXA
	 GU45EtVCVFXTvXFLITbenR7G7W03vS8kgWw4ASSasDn2DTRJhoPifOOrsfOYFC3syA
	 s95eINJI7BqrlGwmiRZ7SzXV55jv2wEaDx0XuzV1XBya0gE8Qa+O1vM5OGpp6Rro4O
	 K3Wxkbnl9O9Mw==
Message-ID: <sashiko-outbox-263154@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] watchdog: wdt: bound the heartbeat to the width of the
 counter
Reply-To: sashiko-reviews@lists.linux.dev
To: "Guanglei Zhu" <zhugl3@xiaopeng.com>
Cc: linux-watchdog@vger.kernel.org
In-Reply-To: <20261211101700.1859987-1-zhugl3@xiaopeng.com>
References: <20261211101700.1859987-1-zhugl3@xiaopeng.com>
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
Date: Fri, 11 Dec 2026 10:48:28 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] watchdog: wdt: stale 65536 heartbeat upper bound in modinfo and
  wdt_init()
--

commit 229b996e3be0522078f0c3a60062ce76a33d5520
Author: Liu Chao <liuc63@xiaopeng.com>

watchdog: wdt: bound the heartbeat to the width of the counter

This commit lowers the maximum accepted watchdog heartbeat in
wdt_set_heartbeat() from 65535 to 655 seconds so that the value scaled by
100 fits in the 16-bit WDT501 counter.

> diff --git a/drivers/watchdog/wdt.c b/drivers/watchdog/wdt.c
> index 71517a9f8a7b9..14cc17a2b239c 100644
> --- a/drivers/watchdog/wdt.c
> +++ b/drivers/watchdog/wdt.c
> @@ -182,7 +182,7 @@ static void wdt_ping(void)
> =20
>  static int wdt_set_heartbeat(int t)
>  {
> -	if (t < 1 || t > 65535)
> +	if (t < 1 || t > 655)
>  		return -EINVAL;
> =20
>  	heartbeat =3D t;

[Severity: Low]
Should MODULE_PARM_DESC(heartbeat, ...) and the fallback pr_info() in
wdt_init() also be updated to match the new 655 second limit?  Both still
state 0 < heartbeat < 65536, so modinfo reports the old range and loading
the module with a value like heartbeat=3D1000 falls back to WD_TIMO while
printing a message that contradicts the enforced bound.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211101700.1859=
987-1-zhugl3@xiaopeng.com?part=3D1
