Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797237494;
	b=dwWTCOGHszkPA+oGtG+cXi2L5Vc76oS7IDiFwuX2fSBVLQn5+BRe43B5mHACmeNP3q64
	 7JdKkSKxQPdxc3N/M4HBvXqYDogN2cyOzBk0vBMvicVakTJjhZzn34yusCoyZ3ATBEZoJ
	 d3dnKT7wokkCb6EheFs6yBrtoooVHuAN7leaKpnMWPCCmYuCjDUXikeGbJJDMW0ARiBY4
	 LDMcgjtV1PMUTM53d06G0JCxu5rvBi5FcwAmm02xq6gBNuiDpze2nFuFWfNh+OE5npZB2
	 dbOX5vwh+DpJLVxyn3qQrHgdUeDd8i6ILSt4weOO0fWP+EBucWnaEv1e/Pli+XypAjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797237494;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=DHVgMnbEjXSdD53MVNGnz1rKgo7BQAhNu3+BI7TkpCI=;
	b=ir75FolC62saFA7Ni9BSkXeAGfpveuabZYNiDPJ31VqfyVJBrtUCbrpakYoI7mTMPhP9
	 Lx74ECLQ3nSQiX6YULAUGJslMjuzi+CD19p1FnG2/zym9RtedKrPROQaNIBndoUo6Yra0
	 5UweVTFJ+TY86LJaf9ZG03SQc3DUwQfGvMUnsybHM7izmeqr2qF4W2HinluOzc2hi8PTT
	 RGN272I8gE4La0AxiYueA14bLP2hZ+72Xb10DMOr8AtoST0jJuZXDgfsPfaBTXHLpmlQs
	 bP+I0F8+v5zxBM3fH0TAAPI0bHr7WfhQjKcELBtTlyJFvJuPTqwgtWqGotCTjpJhMCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eFo1R+aK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF762606A31D
	for <linux-watchdog@vger.kernel.org>; Mon, 14 Dec 2026 08:38:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eFo1R+aK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A9E8B1F00936;
	Mon, 14 Dec 2026 08:38:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797237494;
	bh=DHVgMnbEjXSdD53MVNGnz1rKgo7BQAhNu3+BI7TkpCI=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=eFo1R+aKDfNGR20VgbClVCP6NuCKyMS6P5tRyyHmnNKlhsR5ubNdzpNP7Rj7422tK
	 YpOjvx8tNYOfC81FbLSex5icFjqyVvTZ3isn9zZfXazlFEUeEAWDHvbxBbSOjvcDIq
	 pBHGZjFuBxGtKpITnTlO9WxUq17xeHlgG2WLL/wsHtTUjCvRDp9Ojav+GEQA96RiiO
	 jUbFDWKR8Z0X+X5WCqIbjzUwugHNTJKBZSe86GywAuQ23t4wEevdcaCpcShZMsmNTy
	 pI+mdut9AT398AKjU6YhsVVMBzuMQmqdaeYn6c/Y/KBlpi5GoyJ6lujOXVB7BNXK2o
	 PalJldd5KAdaA==
Message-ID: <sashiko-outbox-268131@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] watchdog: keembay: init wdd before requesting the IRQs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yuanfu Xie" <yuanfuxie@stu.pku.edu.cn>, linux-watchdog@vger.kernel.org
In-Reply-To: <20261214082859.2496930-1-yuanfuxie@stu.pku.edu.cn>
References: <20261214082859.2496930-1-yuanfuxie@stu.pku.edu.cn>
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
Date: Mon, 14 Dec 2026 08:38:14 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] watchdog: keembay: probe requests th_irq before
  timeout/pretimeout setup
--

commit 6bcf654ec73b767a2b569025d4319e6f3aee7cf8
Author: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>

watchdog: keembay: init wdd before requesting the IRQs

This commit moves the wdt->wdd field initialization and
watchdog_set_drvdata() ahead of the devm_request_irq() calls in
keembay_wdt_probe() so a pending threshold interrupt does not reach
keembay_wdt_th_isr() with an uninitialized watchdog_device.

> diff --git a/drivers/watchdog/keembay_wdt.c b/drivers/watchdog/keembay_wd=
t.c
> index 9405ac8508aa1..df710ba51f8cc 100644
> --- a/drivers/watchdog/keembay_wdt.c
> +++ b/drivers/watchdog/keembay_wdt.c
> @@ -208,6 +208,16 @@ static int keembay_wdt_probe(struct platform_device =
*pdev)
>  	if (!wdt->rate)
>  		return dev_err_probe(dev, -EINVAL, "Failed to get clock rate\n");
> =20
> +	wdt->wdd.parent		=3D dev;
> +	wdt->wdd.info		=3D &keembay_wdt_info;
> +	wdt->wdd.ops		=3D &keembay_wdt_ops;
> +	wdt->wdd.min_timeout	=3D WDT_LOAD_MIN;
> +	wdt->wdd.max_timeout	=3D WDT_LOAD_MAX / wdt->rate;
> +	wdt->wdd.timeout	=3D WDT_TIMEOUT;
> +	wdt->wdd.pretimeout	=3D WDT_PRETIMEOUT;
> +
> +	watchdog_set_drvdata(&wdt->wdd, wdt);
> +
>  	wdt->th_irq =3D platform_get_irq_byname(pdev, "threshold");
>  	if (wdt->th_irq < 0)
>  		return dev_err_probe(dev, wdt->th_irq, "Failed to get IRQ for threshol=
d\n");
> @@ -226,15 +236,6 @@ static int keembay_wdt_probe(struct platform_device =
*pdev)
>  	if (ret)
>  		return ret;
> =20
> -	wdt->wdd.parent		=3D dev;
> -	wdt->wdd.info		=3D &keembay_wdt_info;
> -	wdt->wdd.ops		=3D &keembay_wdt_ops;
> -	wdt->wdd.min_timeout	=3D WDT_LOAD_MIN;
> -	wdt->wdd.max_timeout	=3D WDT_LOAD_MAX / wdt->rate;
> -	wdt->wdd.timeout	=3D WDT_TIMEOUT;
> -	wdt->wdd.pretimeout	=3D WDT_PRETIMEOUT;
> -
> -	watchdog_set_drvdata(&wdt->wdd, wdt);
>  	watchdog_set_nowayout(&wdt->wdd, nowayout);
>  	watchdog_init_timeout(&wdt->wdd, timeout, dev);
>  	keembay_wdt_set_timeout(&wdt->wdd, wdt->wdd.timeout);

[Severity: Medium]
Should watchdog_set_nowayout(), watchdog_init_timeout(),
keembay_wdt_set_timeout(), and keembay_wdt_set_pretimeout() also move
before the devm_request_irq() calls?

If a threshold interrupt is pending when devm_request_irq() unmasks
wdt->th_irq, keembay_wdt_th_isr() calls keembay_wdt_set_pretimeout()
with 0 and overwrites wdt->wdd.pretimeout.  Probe then reads back 0
instead of WDT_PRETIMEOUT and silently leaves pretimeout disabled.

Because TIM_WATCHDOG_INT_THRES has a non-zero reset default (see commit
29353816300c ("watchdog: keembay: Update WDT pre-timeout during the
initialization")), keembay_wdt_set_timeout() can also trigger
keembay_wdt_th_isr() itself while probe is programming the registers:

keembay_wdt_probe()
  keembay_wdt_set_timeout()
    keembay_wdt_set_timeout_reg()     <-- TIM_WATCHDOG < reset threshold
    keembay_wdt_set_pretimeout_reg()
      if (wdog->pretimeout)
      <hardirq>
        keembay_wdt_th_isr()
          keembay_wdt_set_pretimeout(&wdt->wdd, 0x0)
            wdog->pretimeout =3D 0
            keembay_wdt_writel(..., TIM_WATCHDOG_INT_THRES, 0)
      th_val =3D wdog->timeout - wdog->pretimeout  <-- full timeout
      keembay_wdt_writel(..., TIM_WATCHDOG_INT_THRES, ...)

The same nesting can interleave the TIM_SAFE unlock and register write
in keembay_wdt_writel() and drop a write.  Moving the timeout and
pretimeout setup before requesting the IRQs (and clearing any latched
threshold interrupt first) would avoid both problems.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214082859.2496=
930-1-yuanfuxie@stu.pku.edu.cn?part=3D1
