Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796985924;
	b=Dxt8DxkDEQhW7yTra/y4881RduNjrOvNQ0V4Ff6snZFMQhJXhUppf+5axXUjSNKgYHkF
	 wUEW3Qd+Jcu5Eo7H3OfI/ZvlCAMLO6VnN3/uNz9IFSwpNOhgJq4mqSXhZN7QYwZii1fLz
	 Gxt+9uiH9RA7uV5XMxua9vlrIcUIBBRcSInv/m7uwIyLn+/PuW07I2PgEeMoL1wQdArvB
	 tbCAWTkfmJYauAIXO6mIdMGsScFaT5werf+khuddTa1KZGZiKZzUG9XEMrSU4x1Ac0lFN
	 +zn+dDb/b1ve4j52d57atW9X2GyPmefflc+GhBFG5Ro919vuYVFvTTRmmvLT6F1dRdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796985924;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=pJHFpu3ytCaLGrtl+gNZNBbADrnX9q2lFNE/sglFe68=;
	b=Rv7V5xyfZJOx2zBVUDEhqB7RZuumQxLGOhQjoWayOWRRt5KCMCKG0EySeHZEy3H0I3n3
	 KgAFq/u9LrFqi6ZIzMQ/iNq7CAL6dGTs5jn/GB01WmTOfS2/7bC1UPrBQtRoriC1M++yL
	 naQ76wQNPl01k4VhJUwsfvCTgB2E9KA35PHTKPZQclHvY0tocADYU618pJZDtkHRu00nR
	 /3xpu/Jcg9ZQNPYzzdtTibi+36T/QDSlN7CFxNYNbpiU5fkbHvvejLjeLj1htbEztFmpr
	 m+5IDVwhS5MrEiTULKnHxv2FfbRBZF1Voci5AIm2un6wApfDdNXsMt+IT7onvFCUFUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kPA8ThtT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BFD9606A31A
	for <linux-watchdog@vger.kernel.org>; Fri, 11 Dec 2026 10:45:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kPA8ThtT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E27E31F0092B;
	Fri, 11 Dec 2026 10:45:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796985924;
	bh=pJHFpu3ytCaLGrtl+gNZNBbADrnX9q2lFNE/sglFe68=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kPA8ThtTAh+g93SNXYRmntAXBPgWNRDajXV8TMiKKyUi+nqI/IIi6dTmtxGxTXtwX
	 J+U2TIi+lf7k+zI17NOS5ocDJl0JPcih3LqIE+ZOvcVpqxR5YiuatFJbzuWHk4dBI5
	 Y7pFXhPgAmcTlPizk5HbxrhIPfiWHkAkKsXbZJ3/nhqpJcdAD4kY031KLawlkz/UlU
	 TEOgKeKt3Ab7lS0E/Nofa+VE2KG5kL5qCdCNrGftM2n2pBdIUZjglncFnD8yvobgm7
	 LZi3eDTt7KiBpLtv/U2Nl3VL/IW9+Y1KmMm2SKD49sCnCZ2GKrGgqsnmEIXd96q/Gs
	 PRy6vyvxPUtuQ==
Message-ID: <sashiko-outbox-263141@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] watchdog: pika: validate the heartbeat from
 WDIOC_SETTIMEOUT
Reply-To: sashiko-reviews@lists.linux.dev
To: "Guanglei Zhu" <zhugl3@xiaopeng.com>
Cc: linux-watchdog@vger.kernel.org
In-Reply-To: <20261211101658.1859933-1-zhugl3@xiaopeng.com>
References: <20261211101658.1859933-1-zhugl3@xiaopeng.com>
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
Date: Fri, 11 Dec 2026 10:45:23 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] watchdog: pika_wdt: pikawdt_ioctl() caps WDIOC_SETTIMEOUT at 2
  seconds
- [Low] watchdog: pika_wdt: missing Fixes trailer for commit
  618efba999d0
--

commit 0983ba9e6aea6b2f745f22a5d312b7864e4acde2
Author: Liu Chao <liuc63@xiaopeng.com>

> watchdog: pika: validate the heartbeat from WDIOC_SETTIMEOUT
>
> The user space timeout is taken from the caller without any check:
>
>     if (get_user(new_value, p))
>             return -EFAULT;
>
>     heartbeat =3D new_value;
>
> It is then turned into the next deadline of the internal timer:
>
>     pikawdt_private.next_heartbeat =3D jiffies + heartbeat * HZ;
>
> A zero or negative value puts the deadline in the past, which makes the
> timer stop patting the watchdog and reset the machine right away, and a
> large value overflows the multiplication.
>
> The hardware is programmed for WDT_HW_TIMEOUT seconds and the timer runs
> every WDT_TIMEOUT, so only a heartbeat within that range can be honoured.
> Reject anything outside it.
>
> Signed-off-by: Liu Chao <liuc63@xiaopeng.com>
> Signed-off-by: Guanglei Zhu <zhugl3@xiaopeng.com>

[Severity: Low]
This looks like a bug fix for unvalidated WDIOC_SETTIMEOUT handling.
Should this include:

  Fixes: 618efba999d0 ("[WATCHDOG] Pika Warp appliance watchdog timer")

> diff --git a/drivers/watchdog/pika_wdt.c b/drivers/watchdog/pika_wdt.c
> index 09fc76aaa0513..6cbfca0b38c82 100644
> --- a/drivers/watchdog/pika_wdt.c
> +++ b/drivers/watchdog/pika_wdt.c
> @@ -196,6 +196,9 @@ static long pikawdt_ioctl(struct file *file,
>  		if (get_user(new_value, p))
>  			return -EFAULT;
> =20
> +		if (new_value < 1 || new_value > WDT_HW_TIMEOUT)
> +			return -EINVAL;
> +
>  		heartbeat =3D new_value;
>  		pikawdt_keepalive();

[Severity: High]
Does capping new_value at WDT_HW_TIMEOUT break WDIOC_SETTIMEOUT for
timeouts above 2 seconds?

WDT_HW_TIMEOUT is only the 2-second hardware reload period in
pikawdt_reset().  pikawdt_ping() runs every WDT_TIMEOUT (500 ms) and
pats the hardware until next_heartbeat expires, so timeouts well above
2 seconds work, including the 15-second default WDT_HEARTBEAT.

Rejecting values above WDT_HW_TIMEOUT breaks watchdog daemons using
standard timeouts, even when writing back the default returned by
WDIOC_GETTIMEOUT.

To prevent heartbeat * HZ from overflowing without breaking longer
timeouts, the upper bound should be a software limit (such as
INT_MAX / HZ) rather than WDT_HW_TIMEOUT.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211101658.1859=
933-1-zhugl3@xiaopeng.com?part=3D1
