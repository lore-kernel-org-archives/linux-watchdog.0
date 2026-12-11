Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796986258;
	b=22Gvd2YK1ErBaUpGIr21Erghg82LVlMC5wiovkVM3I/kKMNKK+/lGoC2D69AetG2apCx
	 yTdmRZKd4dJ3B9rXXpjJUtBfGyEFWz8ctTPvnvH30sjzwdKIKglTDGLwo2mIVjJsLf4wy
	 AX6KATEpm9l15zg3+vo6lBL+UfKut5F8xymjApsf84sYWvKAcJunInjfS153yFpQngOf7
	 BldiiR93vnddYQN4n2Z9I/ueIbf6gO7sKYW8SkfFHS9eQDjcWl6afkySSRIIsWCZcWO6N
	 nXstwR96kKeX00R29t6H8F9OzRAQiXAnktwthBCvBdZQzkT2BSFnOjtZI/Bmyzqm9ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796986258;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=NaXyv6/5zibgWt14tgqxLkBKwmf/oI0bnrxdecVn2gI=;
	b=cEfCRF63W6X1Ns4LgHQ1UI+uEek/O3O/oW2d2qP6wvWlifctZ6T7zWctoD/Vwb4AQVbW
	 DyQk55hh85jUhREkv8ek6gsSjH3BLVutFHb5+M++wCLvk/T6VMVqCZCG7UASiO+jq8PGH
	 cMvsSQ1MQNZuvjvZ0Ine7L+R21mtTaN5BoUIb0jaFXJjJRDdjkDALGb8vQRaN9HY5N/qp
	 4RVwE5ooWhthySp4pA1vFoa9QHeZGJhB+Fo2JS39u8fjfg1KrwnPXnRhrJ87c+drJLbl6
	 TFyWH5AWMSwOebFzuQgYinrWAZY2CRJjG5eiFIjMDEKW2g75DQTxZYhAjISRBlz6/sw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JPjm9jzi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A1F0606A31A
	for <linux-watchdog@vger.kernel.org>; Fri, 11 Dec 2026 10:50:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JPjm9jzi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 349871F0093B;
	Fri, 11 Dec 2026 10:50:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796986258;
	bh=NaXyv6/5zibgWt14tgqxLkBKwmf/oI0bnrxdecVn2gI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JPjm9jziKfzIXfuVDcn/hggDZmj10O0Qf2MAschikPpd7RD+XSKbvwrFrV1wc9N9K
	 7hHn/V8qSXlypWqSLI29pLOvfQKUJBPvVE7sOvwHXtQM0jOc47WOx6DnDz1G9ePxDr
	 M94YErX0Y1L1Ni8C84fTRWwU1zTMWHw0u0cfuvhZpBL2t/kOWVOYEcQUUK1zrStwQw
	 HLYKTvfLy2DT59PE6F2GDOu6nhfaoGDmUNrBQaGZFi6hvkVDUzbBPJ7zb4iHQkC2jQ
	 oU3JWgw26lJuGNI1MXHpgCzWtkum7y+XJGEY/M7xQb3pfOuwVIOnq/9THZ/j1gWKQD
	 l9+0CmtHDUanA==
Message-ID: <sashiko-outbox-263160@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] watchdog: alim7101_wdt: honour nowayout in
 WDIOC_SETOPTIONS
Reply-To: sashiko-reviews@lists.linux.dev
To: "Guanglei Zhu" <zhugl3@xiaopeng.com>
Cc: linux-watchdog@vger.kernel.org
In-Reply-To: <20261211101655.1859879-1-zhugl3@xiaopeng.com>
References: <20261211101655.1859879-1-zhugl3@xiaopeng.com>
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
Date: Fri, 11 Dec 2026 10:50:57 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] watchdog: fop_ioctl() returns -EINVAL instead of -EBUSY on
  nowayout
- [Low] watchdog: alim7101_wdt: commit message misstates nowayout checks
--

commit 8f2ebcf815005afb5254962595d2833821578863
Author: Liu Chao <liuc63@xiaopeng.com>

watchdog: alim7101_wdt: honour nowayout in WDIOC_SETOPTIONS

This commit rejects WDIOS_DISABLECARD in fop_ioctl() when the nowayout
module parameter is set, preventing userspace from stopping the watchdog
via WDIOC_SETOPTIONS.

> The driver stops the watchdog from fop_ioctl() when the caller asks for
> WDIOS_DISABLECARD, and the close path and the write path both consult the
> nowayout module parameter before they let the watchdog be stopped:
>
>     if (!nowayout) {
>             ...
>             wdt_turnoff();
>     }

[Severity: Low]
Is this description of the close and write paths accurate?

fop_write() is the only path that checks nowayout, and it only gates
setting wdt_expect_close =3D 42 on the magic 'V' character.  fop_close()
checks wdt_expect_close =3D=3D 42 before calling wdt_turnoff(), so the quot=
ed
snippet does not appear in the driver.

> diff --git a/drivers/watchdog/alim7101_wdt.c b/drivers/watchdog/alim7101_=
wdt.c
> index e9611c76a2696..be1fe5ded7df2 100644
> --- a/drivers/watchdog/alim7101_wdt.c
> +++ b/drivers/watchdog/alim7101_wdt.c
> @@ -256,6 +256,8 @@ static long fop_ioctl(struct file *file, unsigned int=
 cmd, unsigned long arg)
>  		if (get_user(new_options, p))
>  			return -EFAULT;
>  		if (new_options & WDIOS_DISABLECARD) {
> +			if (nowayout)
> +				return -EINVAL;
>  			wdt_turnoff();
>  			retval =3D 0;
>  		}

[Severity: Medium]
Should this return -EBUSY instead of -EINVAL when nowayout is set?

The watchdog core (watchdog_ioctl() -> watchdog_stop() in
drivers/watchdog/watchdog_dev.c) returns -EBUSY when WDOG_NO_WAY_OUT
prevents stopping the watchdog.  Returning -EINVAL diverges from that
convention and conflates a blocked disable with an invalid option mask.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211101655.1859=
879-1-zhugl3@xiaopeng.com?part=3D1
