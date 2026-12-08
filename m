Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796773904;
	b=yYyrnDr/5xVUYWw2/csGzpUHJAXC4z64+jmZAo7HB18AJlSwK+UXODEFr0hFsNREfjbQ
	 WUIC3aKd7j7oSDA4E/gqwyrmfy54apJ9mU67XAzb2pSDC184u7jiVHoONY0CdCRuSMVDx
	 PDpXRUc6HdtuvQ4SvFCjJAuILs4S55dagtvRzDtKVx+QUu7TIZeAiZ9fYDYUq72fviQK1
	 EkC5JUGTsmddTjttbcH+q8c+dI8nBapB/L6iLFcPwt6lKovwy6JDXP2P3ToMFmLwsiIKW
	 vt3q0vVFZfwNI+z5gXXNEAaeFSHn3u6JB812cERiTBvf0bIJuBncrb7OS4AOD4gbjBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796773904;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=FugpDHM1qCaO+rg2mYL7S2cg/EZkByoSf60TRDMd5Zo=;
	b=vbkWAf3+ImyC70mVInI0D2rsuv8UPMBQ+MCih2HkO2noDeMeq4OKnKyseZ6jft87vrId
	 t81YSnwGM9O76Bm+CkI2vCItQd1ejdb4kQ4032OaRYSz8GRKk5TMa+ANSw3qn6KDYlw5v
	 +J+M5XT3CmIzptW8onme2Rv4yGAlQLqp+OUDVbR0UjC5jcrWpP1yyKOfkXXQFgfpQ+Lqk
	 Pt0sRUDHRLqbMx2Mx0FZFYrYQxQ13ukLCGL2CuZQ3NDjiGKWq9UBz8alPZMWNa46CvRtq
	 17i3yo1eBgiNqzixMqOnp6q79TXKDsMDvNrET/yaU9oTDwdEFTq4WGA7sFUyEnk/tXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H0BFQYxc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFADF606A31D
	for <linux-watchdog@vger.kernel.org>; Tue,  8 Dec 2026 23:51:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H0BFQYxc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 876741F0092B;
	Tue,  8 Dec 2026 23:51:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796773903;
	bh=FugpDHM1qCaO+rg2mYL7S2cg/EZkByoSf60TRDMd5Zo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=H0BFQYxc2WppwytjVOPXGo52AgjIhg7rSq6DKsPEPZKbmVI+ccvzifFJBdhrNMTW1
	 gfoTxSvgBZj0tcLyyAf76GD+AT608kmUKR2fxwgyG69261eRJpmUgaCPnP3IqOdd1N
	 UCWJEaSCQgZQ8tyyGixYkhKRGeWetY6UKLjCwewujUx6TnbNhTHWxF/lO/fpTtmael
	 TuJv1+rwJ5G18p9x24K9jqewSBplokOhxOwzglaTHVd2fOfz0gK7hvxq+jD1GgtyV8
	 JaVerShGpRfJAPN9c5eP/eukcDmp047GQHbaGgK8d6pASasg7JT39zTqvMZzHWZ+cM
	 KmCfRbNSSvs5g==
Message-ID: <sashiko-outbox-257692@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] watchdog: ath79_wdt: don't leave a stale wdt_base after
 a failed probe
Reply-To: sashiko-reviews@lists.linux.dev
To: "Rosen Penev" <rosenp@gmail.com>
Cc: linux-watchdog@vger.kernel.org
In-Reply-To: <20261208233906.194386-1-rosenp@gmail.com>
References: <20261208233906.194386-1-rosenp@gmail.com>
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
Date: Tue, 08 Dec 2026 23:51:43 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] watchdog: ath79_wdt: ath79_wdt_remove() causes NULL deref on
  open fd
--

commit dd531167b5d1c5e64855dddf6ffd89a5745dc7ac
Author: Rosen Penev <rosenp@gmail.com>

watchdog: ath79_wdt: don't leave a stale wdt_base after a failed probe

This commit maps the watchdog registers into a local variable in
ath79_wdt_probe(), assigns wdt_base only after earlier fallible steps
succeed, and clears wdt_base on misc_register() failure and in
ath79_wdt_remove().

> diff --git a/drivers/watchdog/ath79_wdt.c b/drivers/watchdog/ath79_wdt.c
> index 02783c1ec5264..f1ba76e4645cb 100644
> --- a/drivers/watchdog/ath79_wdt.c
> +++ b/drivers/watchdog/ath79_wdt.c

[ ... ]

> @@ -289,6 +292,7 @@ static int ath79_wdt_probe(struct platform_device *pd=
ev)
>  static void ath79_wdt_remove(struct platform_device *pdev)
>  {
>  	misc_deregister(&ath79_wdt_miscdev);
> +	wdt_base =3D NULL;
>  }

[Severity: High]
Can clearing wdt_base here cause a NULL pointer dereference if /dev/watchdog
is still open during a sysfs unbind?

ath79_wdt_driver does not set suppress_bind_attrs, and misc_deregister()
only blocks new opens while existing file descriptors stay open.  The file
operations never synchronize with ath79_wdt_remove() or check wdt_base for
NULL before calling ath79_wdt_wr() and ath79_wdt_rr():

CPU0 (sysfs unbind)               CPU1 (watchdog daemon)
                                  open("/dev/watchdog")
ath79_wdt_remove()
  misc_deregister(...)
  wdt_base =3D NULL
                                  close(fd)
                                    ath79_wdt_release()
                                      ath79_wdt_disable()
                                        ath79_wdt_wr(...)  <-- NULL deref

On 32-bit MIPS ATH79 hardware, the watchdog registers live in KSEG1 where
iounmap() is a no-op, so setting wdt_base to NULL turns unbind-while-open
into a deterministic kernel oops on the next keepalive or close.

Rebinding while the old fd is open also leaves WDT_FLAGS_BUSY set, making
new opens fail with -EBUSY while the stale fd can still ping or disable the
rebound hardware.  Setting suppress_bind_attrs =3D true on ath79_wdt_driver
would prevent unbinding while the watchdog device is in use.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208233906.1943=
86-1-rosenp@gmail.com?part=3D1
