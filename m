Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796774010;
	b=U6p9BfQfgSZBuVCP2qe1yJDX8EYQ8T61At/FTabWx+eShl/M3DIlt5Yy71qqCKJkKRIP
	 nH9UUQD+8HxnwH33936DgOAh/Uhekf6Xw5u6pb/Jqdw5EoAqnCY4Qp8L6fN/idOnih8Yz
	 bv+HWgfdJPu0i71WeL1W23Jqg1pR+/TGRdYbZGkiQ1G2yHfSQPKDB+hVZ4XwFGsQFXM9q
	 bW/184BIkI2Dm6CG02hWWiuORtF/Y406GTqpBAxuaccMVZbFSGHAgPg1REl0nSjzuq7+6
	 txCe1DDDsO1/tfOpsdlBBht7m1i7CVFC3hgkJ9u7FyLMpq4kn+4NN+sahwAF4RsypxQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796774010;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=gdAGDkAQDt3Ik7QioMFTm1H6qUk9QE/fYw5sB/f9FSI=;
	b=5NAvutCIV5GU8RnuWbcx6Dz7pTYN+mBKO9Pr9pu352kNS4MkZaQ0W7unG2zWFBYq/F/d
	 0ZI1ZD8nLkNyV/4y9DBQ0rSz4qrR3BefEDkB34sLdekiLeDJ7h8e9GfIQDLZv6KhXWJ6T
	 gSy05eAVN43nBaAUixR6bBMndBg8zZBPkVEBfQ6r4jUHs5TEtWAzUTPtsfEPdgS8IsTsb
	 MzDsp70odCH1kkoslea3+NsHATrn0pC5xMm94SPSOZwMF0G3Un/q8znolFRfdLbA27Oac
	 /p3xCcyoYjkVJE5kgaaOStsEuytv+nOShHVnbaga80XsN6UHI7TBVbqc276cvP5owgQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YeY6md+b;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.42
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com [209.85.208.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3804606A32D
	for <linux-watchdog@vger.kernel.org>; Tue,  8 Dec 2026 23:53:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3804606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YeY6md+b
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6b167ffd132so542807a12.1
        for <linux-watchdog@vger.kernel.org>; Tue, 08 Dec 2026 15:53:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796774008; cv=none;
        d=google.com; s=arc-20260327;
        b=SZ2jvtK/vcRQbgThDJos5a39pnrWJGpvrropeQxy0+ZegG1hyAKP7kugVvlmo92SrS
         VQWOOVsi0NOFlxEpOoX3HCg2WUrOENNZ4tuY00IZc2OVD+bk5ZCrphuBDJ6zEMTORs43
         4uODeFxOCa5XefSOYUroGQWe/+/6aQQ0SakJtpAORKi7LJanKPMdDMlJZC3k+5KsASgE
         4yWoLWkBirAVS2DsKJXbaoGLIAiXXnL5MvxR5wIG1J1YEgPVqg1SMt19BRZkgQoNvzLJ
         fIXcmytKMqRP2RXAKuGDmStNW+xMFe9gUge5ovE1xurYORenTbkoU+4Nu/9G4CZZ64DH
         WxJg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=gdAGDkAQDt3Ik7QioMFTm1H6qUk9QE/fYw5sB/f9FSI=;
        fh=zt2hjtFWVrBSbexOnXx/digRN2O0tNSOK4/ceCsrIlE=;
        b=X7IBgWX6hC6BBXG82xOFG+wi+LurBNUCjvx0nWsQ7ymF/RuvR/XRD0Uc+JB6oY0/VI
         aH9TPRDlmdcym+QhSfHOzJBIUd0n9AlMp6lQHY38b/wc+6+dn8fWqFBdQgjOchvHsylw
         5gTtTNqERznWDHdgDvfJiuTn/xGZLW0FDe5iMsawybxTL9up2njgIazWvYrq7iI7Gctu
         cGl6N7T0Q9+6AEIVGcQ0F7GlgYmRei5M2nYr2pLsjUK4PT0aZ11puIBMLbrbH9+DF3Hi
         MufGblc/T7HQClQ+x/1fMX1pAU3Tdpy2W/64rJJUJprfjUdcXqhQYxuxz/qAlfpNqcyj
         JYCw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796774008; x=1797378808; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=gdAGDkAQDt3Ik7QioMFTm1H6qUk9QE/fYw5sB/f9FSI=;
        b=YeY6md+bjBO+Ft3wcztG6edzxj0MYdi7tvMZPUXHN1/Ih4hhZqXh+3QatDhoDMGKv4
         GBxiJh3rlY+zhusQ56clT+3Wc534TG4R1qNDkjzordt2xKYobKuViVRvggsOK0zWtmti
         Rk51SLHvtYyuJoJ2MTlHz9bGCp4+fKxm1cOt0h20aeZmDSp6BYRblg6egA5+mIwEzZ/f
         +jg5GcQr+BNBGmF+cS+daFPpupM4oCU3CoO+lqx8jiMW20+V8SCUPTzR16p71+zMclao
         onp+uCkGSbfq92g5HOUqPvO0xxKrakrmisM7hKBHoVD/W8kthE+e57unF06pAkcMKKZ4
         7u2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796774008; x=1797378808;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gdAGDkAQDt3Ik7QioMFTm1H6qUk9QE/fYw5sB/f9FSI=;
        b=EfV/G8pR2/SVUyKXXVLciAu9jJlPVZnEbDwserypSOFAQfpMhN38zIv4nVZcA8VH9S
         omXE5l9PSzwLYjzI+GGEWdBzeABQwjFu9MX31tkveIWOHeDeutIyXODEDKbnSBfOF6VU
         8vZ2XaOTcjbnHbhRZa0+wTa+SVu5hDx2FABIJGM0ybAHYEaRHB6KRruf/5I+s7IFjlFW
         tK+uYGOBuULGJeT5YieztQjLvG8g7AyI3AhpuagPJ2uy7PDH6wCvDrTdf40VM0DE19F2
         Y3E/Uf4zbHln5zH3RHFj0nIjnqpbLImV8foRY1SyGEFIsc3kDgWezAQU0SGzLUzxik2P
         GaPA==
X-Gm-Message-State: AB4q+uEW42c70GEnyuUcEU6lqmcYj2j1kW9KtaTdzXRAl31gvYF1WTAb
	bNHBh3ofd/TIJEPBGiAvBamlmP2+DnI+oyMgv13cAiQEC4YNXahsfpgG/zCbFn6wuaJTj4v6xmh
	kUeoxT6ewbKvAxR70pwf5HF3wPtmOPpM=
X-Gm-Gg: AZFdTZfeEGfOqoEzyhVFX40FOIAqGdVgnRuFoqTibApSLOcV7pdPg5N3GFogQ+Tcp1v
	2Nka6PlsS6c/6yIGWI1UZms+TkvkjWf6Vb6TSUSll0j/alURP+SJzAQPlfqjwuTXkugIsfBIxWH
	c0pj0uGW8e4JzbNcMPO2CFSyfTYg0QZwrv4A/i8kL8x3pqO4/H04aMw2y247Zu4AHACcIiBrj62
	NOj4syS1jLnqCe1jU+YRGehjYZs1hNSZUHGOz1loTkJd0acZCohpdsADVrosfDcCiL+2VHkBNFH
	HVBvp0XZZVBiJzbE4SSJIWx7wzUHhHR7CikxwEhW5mtU4C2f95gdvMypZ4j4CdIc3B4IPIwvmWU
	ELagn71OglqpYFOoRjPKBn3twbL5WQGkVwSFhQmc0QhXpVFCqn7vnJ+puNpboUHGxPUXWgRnra0
	z7+p7ZqGNwk/ZfGZXg0cll27TtwIxJwRnl/TZY1fUNsDMXUMHZMBqtmUhugFsbenwVEH6+N4+8l
	5YTzkjmgpubAo4s88mHVz6EGAjI5/hF8IA1SjUjfHI/kpg9dw==
X-Received: by 2002:a05:6402:1589:b0:6b4:583b:daf5 with SMTP id
 4fb4d7f45d1cf-6be65f7f08bmr469870a12.43.1796774007879; Tue, 08 Dec 2026
 15:53:27 -0800 (PST)
X-Mailing-List: linux-watchdog@vger.kernel.org
List-Id: <linux-watchdog.vger.kernel.org>
List-Post: <mailto:linux-watchdog@vger.kernel.org>
List-Help: <mailto:linux-watchdog+help@vger.kernel.org>
List-Subscribe: <mailto:linux-watchdog+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-watchdog+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-watchdog+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208233906.194386-1-rosenp@gmail.com> <sashiko-outbox-257692@kernel.org>
In-Reply-To: <sashiko-outbox-257692@kernel.org>
From: Rosen Penev <rosenp@gmail.com>
Date: Tue, 8 Dec 2026 15:53:15 -0800
X-Gm-Features: Aa3M54rU-XJNnNjvf8ON4J-pbi2vXyadgVTP7QmGLKx9gRjAP2jBZGv73ir8rnE
Message-ID: <CAKxU2N-YQUpGJEwyxuQrFS7p-rnD9BJn4hAeGKxi-xZX=-_oUg@mail.gmail.com>
Subject: Re: [PATCH] watchdog: ath79_wdt: don't leave a stale wdt_base after a
 failed probe
To: sashiko-reviews@lists.linux.dev
Cc: linux-watchdog@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 8, 2026 at 3:51=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [High] watchdog: ath79_wdt: ath79_wdt_remove() causes NULL deref on
>   open fd
> --
>
> commit dd531167b5d1c5e64855dddf6ffd89a5745dc7ac
> Author: Rosen Penev <rosenp@gmail.com>
>
> watchdog: ath79_wdt: don't leave a stale wdt_base after a failed probe
>
> This commit maps the watchdog registers into a local variable in
> ath79_wdt_probe(), assigns wdt_base only after earlier fallible steps
> succeed, and clears wdt_base on misc_register() failure and in
> ath79_wdt_remove().
>
> > diff --git a/drivers/watchdog/ath79_wdt.c b/drivers/watchdog/ath79_wdt.=
c
> > index 02783c1ec5264..f1ba76e4645cb 100644
> > --- a/drivers/watchdog/ath79_wdt.c
> > +++ b/drivers/watchdog/ath79_wdt.c
>
> [ ... ]
>
> > @@ -289,6 +292,7 @@ static int ath79_wdt_probe(struct platform_device *=
pdev)
> >  static void ath79_wdt_remove(struct platform_device *pdev)
> >  {
> >       misc_deregister(&ath79_wdt_miscdev);
> > +     wdt_base =3D NULL;
> >  }
>
> [Severity: High]
> Can clearing wdt_base here cause a NULL pointer dereference if /dev/watch=
dog
> is still open during a sysfs unbind?
I've been told to ignore suppress_bind_attrs commits for Fixes: .
Having said that, this driver does need to move away from the
miscdriver stuff.
>
> ath79_wdt_driver does not set suppress_bind_attrs, and misc_deregister()
> only blocks new opens while existing file descriptors stay open.  The fil=
e
> operations never synchronize with ath79_wdt_remove() or check wdt_base fo=
r
> NULL before calling ath79_wdt_wr() and ath79_wdt_rr():
>
> CPU0 (sysfs unbind)               CPU1 (watchdog daemon)
>                                   open("/dev/watchdog")
> ath79_wdt_remove()
>   misc_deregister(...)
>   wdt_base =3D NULL
>                                   close(fd)
>                                     ath79_wdt_release()
>                                       ath79_wdt_disable()
>                                         ath79_wdt_wr(...)  <-- NULL deref
>
> On 32-bit MIPS ATH79 hardware, the watchdog registers live in KSEG1 where
> iounmap() is a no-op, so setting wdt_base to NULL turns unbind-while-open
> into a deterministic kernel oops on the next keepalive or close.
>
> Rebinding while the old fd is open also leaves WDT_FLAGS_BUSY set, making
> new opens fail with -EBUSY while the stale fd can still ping or disable t=
he
> rebound hardware.  Setting suppress_bind_attrs =3D true on ath79_wdt_driv=
er
> would prevent unbinding while the watchdog device is in use.
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208233906.19=
4386-1-rosenp@gmail.com?part=3D1
