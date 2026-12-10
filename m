Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796877000;
	b=qEh4/TEOkI3Hkfl5bdZu4MLJXd9SJlycaOLHaL53/sBjMWeoKxpgAX1C/KGNuObjokVy
	 ZWewEgKK/oMdTNTKCHV3QRT5JBNCSSFPTTWxveLGXHmWjrr7kcLt6+x0su/ffODuiXv62
	 YYpnim+vjjqH8zZ/dlQXVS+KkUsiT2BykZkW8Y6RToULW196OqTwlnSqX9QimMJrkGeHF
	 L8miwO0tjlNK8ooPzRZm/uYUVC/NMkAETFRHhRSXouChs0VtKfNjrKUzSlwb3/LwNnkGF
	 Vrqrw6/dWba+q6A1EeNtYJ0lE63ZpbD0UK3aZ/jR8dm8qln97JHOHLyxN2HLXUtIArQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796877000;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=b3atOh347ctddXmW87xTObskrJO2vL8j9Vz9dEcoBik=;
	b=JHkTpMaqDdkXVERNqqsI+J1zphrwZlj0wD/3few3BAnM85HJFgiwHIJ9nf5rCqhnYpqq
	 yYIEs3CQ95o2wFwej9pptUdmObeX1EOZXw+9W83eInf6RUZUtbH9W9vWZ3dxJGs3hdLB2
	 qgxQuRV1UwgHYR6NFcWX72YGfh23E/BKqjXWDKzKfG/VMFGK3t+YYfrH4BKleAaZwFsNd
	 ziDpbrFJfpp7kb5SdM2FNuTvtznPZ+iOxMmSfzOimzJ0qpD3yciiQmguOEXI+yrwJ3jYS
	 I0vWv2wn7UEoXd1/LPOxEWrphFQAOTL3Xv70OLWPqzQXMp3awfygpdSNCWgBruZ3ZGw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aeqc64fs;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B49B606A31A
	for <linux-watchdog@vger.kernel.org>; Thu, 10 Dec 2026 04:29:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B49B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aeqc64fs
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6bab10842f8so923488a12.0
        for <linux-watchdog@vger.kernel.org>; Wed, 09 Dec 2026 20:29:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796876998; cv=none;
        d=google.com; s=arc-20260327;
        b=g1Ucqa9WZQGIk0U1IKYBHgRQHXid4IqlHeGxBRwj0SokI+ux4LJYjSK23FkLehbBHA
         P7pDGIRwOk3Ry0+cjxvFxHtLDWcgVrCltMTjCPLjWXNCgNbQOOcWT/4kAO+WXnzwqrg+
         QdQqM6HxKR8YSlcPm6yO92On91DYDfZ2ExPjfMd74EVNMsnOaQ65q0V+ApIpSObhDaRQ
         6h0Au+ubr1feLXnU7j4PV6UcWlP7qBwCmreo6EPJEA6aIs98MnzDgUzhrQUXSF6S3UJE
         QvxWkcobf5oFyIADUlHvoyw2ph75pAChFbU1xKmwkhoiTnb//9s5d4Tb7Uyy4bMuknL+
         0AGg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=b3atOh347ctddXmW87xTObskrJO2vL8j9Vz9dEcoBik=;
        fh=UXlFzY11V6/HmVRaX6JKwkr893ie8PycJYNFHXeVgEs=;
        b=GOBRyGmHKxEruB/+54KI/anQm40t67Z1r6DtI5B1RGFwuco1GW0Wy0U2Raqw018Bca
         EYxmme0W/6kiF4WcMIHJb0UpkCtgIpwVKphSwKVj5k2SxN5KaU1Y/ZyZP2lsJ7UhjjQr
         Stt8OeJ1Mzc6PNCN2CZVlEICYH1heCfNporPTPZTZy8Edpgea30w37+laSTan2FsP6yk
         ZziVVTHnOND5ZrNHYPTK1hs9sH+IAQR7Na2VhaY43hWRiqIPlu06ouAUWLM1iMnZFz+g
         rNR5TZdGDfeTTXvvH0HLqbNE39I6je9NGAu3vBRFbcal7KWYN5P8FMAYzkIXdG/FgBM1
         q3Fw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796876998; x=1797481798; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=b3atOh347ctddXmW87xTObskrJO2vL8j9Vz9dEcoBik=;
        b=aeqc64fsve4uKoY+7J0GBaTy0gu/iPrCTqMILom3PPbdtjsUdBXIM/MvIarGYild6E
         BtBvC39PRrBAQWaSAQ83+Wh0esMm7sVepJ53zO8LyFs6uPRHAy33v7VCEE8L/3g8ZbhJ
         jhliv2W7+9JW4iY9yy1ADJzTWYJdiNibukD/DVgGOL3WBa1pvFg5aqeKgoHg5SRdS+2Z
         aHXNee7Jf+blIrgdSmM6Nx6XJdP9Jv6h+ovmDgdLoYymknaHV0P2XhIKgIlyyHh6mrmr
         U7Lpdy3aN97OpAI3gIXdjDrJCNp6YAvf5rKXuh5gnNMG7kF4nqkspOdUg+eWQL4Imzn+
         eCEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796876998; x=1797481798;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=b3atOh347ctddXmW87xTObskrJO2vL8j9Vz9dEcoBik=;
        b=KgunY+Hnb8nO8PEhVm/W3a6M6NRF22FHzhLDGE32vrLvU3JfHKfrhGXDtbxyWRkPJP
         MidDI9b4ptQdwLFctfvS2I4r8M57Xs65Z2PbRod7NfGI/1gdUaPY+pWKr0RAm/rYmyDX
         YeoUcPAfTNjeYwCP2yGFmB6qEcRJMR4hg4wx59ZNDYC9NULqMqGxkqg2bj1Z03ihvecw
         bUaMDNiZ3lvTleLxV8KiK4B/iqTO9mwNHu2k6kg115FledpQBxgZhlkDzTdVXRswXEYl
         RqQIHrq+tEJhJ33BjE3zOg21YPlkKODZoz3abHioWXdMrAfI3Vh0BrCab9xt4cX4BkUV
         DnCA==
X-Forwarded-Encrypted: i=1; AL+hErH8hkBhoO/X3ImHyqJTbhdq7ixkiVFydpwoKRfL59lGND5714pVrxTo3IBIth1R4UBUB4a7ujgoAPnhL7N7/Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uGr4WchrgS5c/ZSPkKy/qczBllGWWorWCWHf0OIHZfx7iBx0ibQ
	jtWUUi6E6/lE48b7zRuGnyRXBIojyolRugz0QDJLlLm/UuhHs9hFyNL7dzv0FXw4aeUvt492aOQ
	eABzxlfmTYl9Q4KolMqcGvuo4izXZx7c=
X-Gm-Gg: AZFdTZdcuKpdQfXBWuk/LW88hOsJG1k09Cd4otbL1FqG1pDoNqq8/BISOc+iZShteSB
	l3iF1ctEHJxl3DWFtCUkUtnIXxhO20CRJt5HoPMBu8B2KF9WH5l8XtDs0HlX87/9Nmv6k5+tv+G
	IPM5+8nDr4E8zK8F9enIWXIVMLWvRzRBGoetWVmmWum9CUm9bvx/2rirht7MFZp03RGHo50PGf9
	HllLj04z9rCqbUbreTbRNbG+I+DXgc7JcBp6ez9wiaDMUffOBD9HMXIdhMM6HTh/OlxaruWmBuf
	Ks9uR/L0xa6nadwqwHRHP9xuTO5swvllfh9h5RPiCUmMVZs+GJhQB55pfWWdtoutJ+UwCbj0IYn
	hFnMhGlaXPsZFcZGnY769iBjFkG9RCAYIVnTbJmbF+JKf0xE3B7JkKSXD0cMMvQXVSzx0ac2VO5
	Nt1v7fTCSBUfXtYsSmmzNZBACyPwhaZSFiHrR7I4uDG6ZI2QG1DR9MDWw5iWkSD0N4FNl9iPBKs
	iZNRHq5YQ/U+wsLlDjLNoXeQh4RSTYplqjaEaDimFSXv5CMjA==
X-Received: by 2002:a05:6402:c6c9:10b0:6b7:aca7:2264 with SMTP id
 4fb4d7f45d1cf-6bfd569b462mr543509a12.9.1796876998083; Wed, 09 Dec 2026
 20:29:58 -0800 (PST)
X-Mailing-List: linux-watchdog@vger.kernel.org
List-Id: <linux-watchdog.vger.kernel.org>
List-Post: <mailto:linux-watchdog@vger.kernel.org>
List-Help: <mailto:linux-watchdog+help@vger.kernel.org>
List-Subscribe: <mailto:linux-watchdog+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-watchdog+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-watchdog+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210032653.175241-1-rosenp@gmail.com> <20261210032653.175241-3-rosenp@gmail.com>
 <sashiko-outbox-260113@kernel.org> <51e89cd8-7aa8-4e6a-8470-c92786447a73@roeck-us.net>
In-Reply-To: <51e89cd8-7aa8-4e6a-8470-c92786447a73@roeck-us.net>
From: Rosen Penev <rosenp@gmail.com>
Date: Wed, 9 Dec 2026 20:29:46 -0800
X-Gm-Features: Aa3M54qnnSiFPvUaVL9IJWsBqELjLhxm1FTY-unG6hsDdR6s94S9JCX3-juQn_Y
Message-ID: <CAKxU2N8wMGQxKo+KBU1MBpHhga9+t9wr5u6ab1y_5CO4tfRKUw@mail.gmail.com>
Subject: Re: [PATCH v3 2/2] watchdog: ath79_wdt: convert to the watchdog core
To: Guenter Roeck <linux@roeck-us.net>
Cc: sashiko-reviews@lists.linux.dev, linux-watchdog@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 8:26=E2=80=AFPM Guenter Roeck <linux@roeck-us.net> w=
rote:
>
> On 12/9/26 19:52, sashiko-bot@kernel.org wrote:
> > Thank you for your contribution! Sashiko AI review found 2 potential
> > issues to consider:
> > - [Medium] watchdog: ath79_wdt_probe() unconditionally pings
> >    boot-enabled watchdog
> > - [Low] watchdog: redundant ath79_wdt_set_timeout() skips pretimeout
> >    invalidation
> > --
> >
> > commit c8ead65afb6cff991d31de86d5d70924e415be0b
> > Author: Rosen Penev <rosenp@gmail.com>
> >
> > watchdog: ath79_wdt: convert to the watchdog core
> >
> > This commit converts the ath79_wdt driver from a standalone miscdevice =
with
> > global state to the watchdog core framework with per-device state.
> >
> >> diff --git a/drivers/watchdog/ath79_wdt.c b/drivers/watchdog/ath79_wdt=
.c
> >> index 3c04fcd96beb8..4c73d32bf3b3e 100644
> >> --- a/drivers/watchdog/ath79_wdt.c
> >> +++ b/drivers/watchdog/ath79_wdt.c
> >
> > [ ... ]
> >
> >> +static int ath79_wdt_set_timeout(struct watchdog_device *wdd,
> >> +                             unsigned int new_timeout)
> >>   {
> >> -    if (len) {
> >> -            if (!nowayout) {
> >> -                    size_t i;
> >> -
> >> -                    clear_bit(WDT_FLAGS_EXPECT_CLOSE, &wdt_flags);
> >> -
> >> -                    for (i =3D 0; i !=3D len; i++) {
> >> -                            char c;
> >> -
> >> -                            if (get_user(c, data + i))
> >> -                                    return -EFAULT;
> >> +    wdd->timeout =3D new_timeout;
> >>
> >> -                            if (c =3D=3D 'V')
> >> -                                    set_bit(WDT_FLAGS_EXPECT_CLOSE,
> >> -                                            &wdt_flags);
> >> -                    }
> >> -            }
> >> -
> >> -            ath79_wdt_keepalive();
> >> -    }
> >> -
> >> -    return len;
> >> +    return ath79_wdt_ping(wdd);
> >>   }
> >
> > [ ... ]
> >
> >> +static const struct watchdog_ops ath79_wdt_ops =3D {
> >>      .owner          =3D THIS_MODULE,
> >> -    .write          =3D ath79_wdt_write,
> >> -    .unlocked_ioctl =3D ath79_wdt_ioctl,
> >> -    .compat_ioctl   =3D compat_ptr_ioctl,
> >> -    .open           =3D ath79_wdt_open,
> >> -    .release        =3D ath79_wdt_release,
> >> -};
> >> -
> >> -static struct miscdevice ath79_wdt_miscdev =3D {
> >> -    .minor =3D WATCHDOG_MINOR,
> >> -    .name =3D "watchdog",
> >> -    .fops =3D &ath79_wdt_fops,
> >> +    .start          =3D ath79_wdt_start,
> >> +    .stop           =3D ath79_wdt_stop,
> >> +    .ping           =3D ath79_wdt_ping,
> >> +    .set_timeout    =3D ath79_wdt_set_timeout,
> >>   };
> >
> > [Severity: Low]
> > Does ath79_wdt_ops need a .set_timeout callback?
> >
> > When wdd->ops->set_timeout is set, watchdog_set_timeout() skips clearin=
g
> > wdd->pretimeout when wdd->pretimeout >=3D wdd->timeout.  Under
> > CONFIG_WATCHDOG_HRTIMER_PRETIMEOUT, lowering the timeout leaves a stale
> > pretimeout in UAPI reads and silently re-arms it if timeout is raised.
> >
> > WDIOC_SETTIMEOUT also calls watchdog_ping() immediately afterward, so
> > this duplicates the WDOG_REG_TIMER write.  Omitting .set_timeout while
> > keeping WDIOF_SETTIMEOUT lets the core update wdd->timeout, clear
> > out-of-range pretimeouts, and ping once.
> >
>
> Correct.
Removed.
>
> > [ ... ]
> >
> >> +    if ((ctrl & WDOG_CTRL_ACTION_MASK) =3D=3D WDOG_CTRL_ACTION_FCR) {
> >> +            /* reload the timer with our timeout and let the core pin=
g it */
> >> +            ath79_wdt_ping(&wdt->wdd);
> >> +            set_bit(WDOG_HW_RUNNING, &wdt->wdd.status);
> >>      }
> >
> > [Severity: Medium]
> > Should ath79_wdt_probe() skip calling ath79_wdt_ping() here?
> >
> > With CONFIG_WATCHDOG_HANDLE_BOOT_ENABLED=3Dn or
> > watchdog.handle_boot_enabled=3D0, this overwrites the bootloader's
> > WDOG_REG_TIMER countdown with the 15 s default.  If the bootloader arme=
d
> > a longer countdown for userspace startup, this can trigger an early res=
et.
> >
> > WDOG_REG_TIMER is also modified even if devm_watchdog_register_device()
> > later fails.  watchdog_cdev_register() already schedules an immediate
> > ping when handle_boot_enabled is set and leaves the timer alone
> > otherwise, so setting WDOG_HW_RUNNING without pinging should be enough.
> >
>
> Also correct (unless there is a special reason to keep that, which should
> be documented).
Removed.

Will resend in 24 hours (I think that's the policy).
>
> Thanks,
> Guenter
>
