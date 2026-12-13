Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797120754;
	b=ej4ZRfbyYGAurVO3h60maiWLaHNzsc1UPIa9E/N6ezLG77JEpe+xpDzxTBQrE6Dhwf7n
	 eoA8ccjFYCy46fZbYS7xljpM42Hu90JNsDy3c//CzfWKt0XTVjQRJQpvy1oOU0zOreId5
	 LVJDkDQqQUbeOc4KHRkBqz1Tt2jYE7NassZDsQTkqTKS7Omq6434u/PIyfsOjACZ5e6I3
	 n6r7ABWjMDv25Sf274FSf32Yukccr+rKyqz5DIp7eQf1m+4rJQR+7IgxlKohXL54WcPxU
	 8RhmcAGx/FpQFQAwaEHPmnRm8Fb7j+xR6sEpDlgIXE/0pWje8jRceso2zcSMEzQfSew==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797120754;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=7DX13vs5PJ4AD6G3JUBFdxpquQULfrXYwbkjgZkis/k=;
	b=mcYVvAQJ9oQFcrkOhmVfTXf1aGivANeX6WTFE56QpOTeq0LFZpp7ZuF7KWeU7FpFzXEy
	 5k6KL8OrfJjO6A+gjfzOi6v9u1d5APNhokjyZjXoBMvCGUccwwlwVnwVO4dgqzLt26td1
	 rG/W6U0PWmcZHFcIuTF1MzPxjgqkuhPxXfJXGhgbMFNWmuP8NmnH+MzkQOgOi2P4f/AhW
	 rpqyUaLsZZqjPFkgg/Yvo4eTbImgXWiPPC4Ul8JdmsRfrBaPQ515sdhCWEAdfcqZuWQPE
	 08/g72kRWSUc2y9rh8oZx2qaSriiF1OsmKVDnhVyrij8ruy2NLUGM+g7JtnwDB2bzAA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SOssOHEH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.48
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11B3B606A31D
	for <linux-watchdog@vger.kernel.org>; Sun, 13 Dec 2026 00:12:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11B3B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SOssOHEH
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6bc48670259so2355170a12.0
        for <linux-watchdog@vger.kernel.org>; Sat, 12 Dec 2026 16:12:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797120752; cv=none;
        d=google.com; s=arc-20260327;
        b=OR3f3af832GtZhQXG0eWhnqtaadt+07dWTy6M2VHXOG5Ws9EtN1hZreRhxv3cfw75U
         XJxted3cBYcIJ4vsqNzmeUlQ0n1oprPjPpNeqai0tOcOqzmE3Rs9hh35se4rK7XKqmmq
         LR5V4ImP5mMNa1XSSuJ5/y6HlnmCmgYmwliL0o3Lk8fU1Zrvhp4kheNmD+OxSwhpkWNn
         4M29cgyirLaDIRftDOWksla+sS3yQF59m8G7c6tQ1dIgJfi90/8BeYAOyr4cFj4HGu5Z
         FYz6sizOoNwr5z7HoXxLNikH/VpT/E3NOyqUTJNMFVEQbjNsP9cUau49jxfd65JxoqrV
         rz/Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=7DX13vs5PJ4AD6G3JUBFdxpquQULfrXYwbkjgZkis/k=;
        fh=ERona5+hhTsq1K6NMxYRJs/J+D9wKEFu/EAC8s2ZE/U=;
        b=rrT8/xPTWyh/vMILgr/vtleGf9PMf/VMGrmINJN5FQMnulFukYkUoJNzl1FRSybSza
         RKhrkYe7mUOVwjSSiUZhcXadUw22CMpP5w8ODSb3tulKgz1XTydjF7uPKkJRkAQer0Pm
         xb8mOdup9i9jsJOJROLkUrUUAZfrKMkDA6r0J09lF8XhM3xK4AXwLLJYxSh5kxXWUt+R
         /N0kCwcYWy1g26F0Ff2S+A16FbLjJU7UXR6yRjkXGQ/xdarHjcYDFjczNrsxGcojWzvE
         Gep/v7xxrlMcIlyxEHQawOr0I8jmmS/nGDmn2WpE0ZIMjFDYqWin/GA2gWU7VtWRAhse
         Av+A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797120752; x=1797725552; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7DX13vs5PJ4AD6G3JUBFdxpquQULfrXYwbkjgZkis/k=;
        b=SOssOHEH3wU/4NEq2zfkvwONgBcExJAxBIVF5dLyvwPBny9H7ZTvOXJNTh2Fr8kyHG
         epCNUPqr4WpQk7mtpTb82FG1IjpEUnLDsyquhI0vZDwECQe3V3RL3Ng0FSVkA6GjQyqb
         HpMtw6oJgqr1I9jVve8FPmVz9PkdBv5JmSd2vbuIvnZwiSHNWpgeavwvmIwiAU0wMT1W
         u/gmFiCct5By4AkdllMqFcOYY4sDee7YK1713c+x36WqvHCFkRin0jl15a7GKW+cTFdA
         e27Z6HrUcoiqQ6qYdC0rh2Av4LNF4EtwdtOQf/XFXIiyoQsAT4oR8yhhVAiTbLPqg6kw
         tfvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797120752; x=1797725552;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7DX13vs5PJ4AD6G3JUBFdxpquQULfrXYwbkjgZkis/k=;
        b=I+I0duidiOQ7FRvUwsLX9ceAPCTdr762l14MKSl44mIJt2zwUfhjkeYJjXcjLPDxst
         5pcrZz+pNyX7h07/n+AAEIqmkyIvE6UPnTxNPCn1hWx0SEvEPeqOri33xB10YtQ4cF1T
         dXj1NTxx7lOl4yz41krzVxumb9eHYpxUKxWI236bax1guM5641o8wgmkK1NtUD9phSrj
         KNpI/Y0Ay7+WpV64zFKQh84GpWHL2BXXzC3pqf1AOnURzkL0Ji635eTYF/AGcg/dBo9c
         D/BJohb9NWoUpH93zgh/RasmzeY9wZ2b2E5I0FngIkrwpxs8/wm7PUwUpuW0SrdL16w+
         5jCw==
X-Forwarded-Encrypted: i=1; AL+hErFbRs1urHSrhT1HBisESSNklOMDhSkycTrKcyfWiCNktll/Al30zcsputDFBsksqSc0YoLmcZMrEFMFAtaQ0g==@vger.kernel.org
X-Gm-Message-State: AB4q+uHE9RCvScEgRgSEPKPKsaX7LJ8Kja7OlHGXVxZebY/WXTnxLLRl
	XVgPmutRRAzGokEumcnIbEcHVNc84XDY6oNsiN/m33d5QobXiLZnT962Cn8ndEA3H3NDz1Iwg+X
	5c8lh2xb8PvVckBUMOMF4pOiYy0E+tP8=
X-Gm-Gg: AZFdTZerPdSABrji5WkTjw9DkguvjBtb9W+LF0H7XKnK8QbsMSnzXYqiVcM8EcwZSYT
	lBSC/j84Gf/h2NN3q+W66F9XnfRH7PFpm2wT10UCX980BsZGzPIrlFtKDyWiGPuofYuodWWXZVA
	BI3FdgrYax7VKG07/HHrPqNtAFJHEkIFzraoY6DNCHXE0Vep8KMaACc1Hi0pnZSyjvkuGYt16Rz
	XiKsIBTyiQcMHWfc0ujDh/eoxSxQqyi3i64MjS6pyPHU+ysNzsddArV/b7cxhQB0QeoDp0XjJq7
	a1Y4wIy7Rfz4JLKrTu/MwN3qScz5HbXZXHZqKkNqESEcbE6PGih83YvccdcQOLDddmK+iw2FrT8
	BzOhYKSO8fJOPnC6vEqk/TAhonrHjbQFM8fDUbrVFDiXEm9wsgc2cFFkPJUw+gABO721+NKTW+H
	j6FO2B4bkO3+ApihIUgr95+lFeie+CtFPWjI89hnXWndiwMxZcX5wz94Hd0CQpJQPRJ+zNKYylF
	GYB8VYKByPt1bJTCKxtqv4fd/v+5hZvgjENWnBnqkTFkzbRJndFsEt2EQ9NEnowULNPMhKCAa+3
	0JF1xVpRgPNkZA7bAvOhmFID28DAv7g=
X-Received: by 2002:a05:6402:50d1:b0:6b4:2806:b057 with SMTP id
 4fb4d7f45d1cf-6c36d212873mr1628861a12.35.1797120752172; Sat, 12 Dec 2026
 16:12:32 -0800 (PST)
X-Mailing-List: linux-watchdog@vger.kernel.org
List-Id: <linux-watchdog.vger.kernel.org>
List-Post: <mailto:linux-watchdog@vger.kernel.org>
List-Help: <mailto:linux-watchdog+help@vger.kernel.org>
List-Subscribe: <mailto:linux-watchdog+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-watchdog+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-watchdog+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261212233710.415874-1-rosenp@gmail.com> <20261212233710.415874-3-rosenp@gmail.com>
 <sashiko-outbox-266124@kernel.org> <d22a2bad-8d4d-4e1b-9d00-afe54931cdf4@roeck-us.net>
In-Reply-To: <d22a2bad-8d4d-4e1b-9d00-afe54931cdf4@roeck-us.net>
From: Rosen Penev <rosenp@gmail.com>
Date: Sat, 12 Dec 2026 16:12:20 -0800
X-Gm-Features: Aa3M54pVp6Ol-hyLFGjpeSqNeDlHPl5s0nG6kqWVpmTpk62-8qLWorioJycyWkg
Message-ID: <CAKxU2N8GS6a2xXygugTZdtVHboA8po-y1k9tE=YodE0fx2jdeQ@mail.gmail.com>
Subject: Re: [PATCH v6 2/6] watchdog: booke_wdt: report resets forced by the watchdog
To: Guenter Roeck <linux@roeck-us.net>
Cc: sashiko-reviews@lists.linux.dev, linux-watchdog@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 12, 2026 at 4:10=E2=80=AFPM Guenter Roeck <linux@roeck-us.net> =
wrote:
>
> On 12/12/26 15:44, sashiko-bot@kernel.org wrote:
> > Thank you for your contribution! Sashiko AI review found 1 potential
> > issue to consider:
> > - [Low] watchdog: booke_wdt: booke_wdt_init() misses offline or onlinin=
g
> >    CPUs
> > --
> >
> > commit 95c8a9fad048f86efb31cf57de5effc56507b9e8
> > Author: Rosen Penev <rosenp@gmail.com>
> >
> > watchdog: booke_wdt: report resets forced by the watchdog
> >
> > This commit reads and clears TSR[WRS] across all CPUs during
> > booke_wdt_init() on non-Book3E-64 systems so the driver can report
> > watchdog-induced resets via WDIOF_CARDRESET.
> >
> >> diff --git a/drivers/watchdog/booke_wdt.c b/drivers/watchdog/booke_wdt=
.c
> >> index 993e811ff9d25..e9f049b2a883d 100644
> >> --- a/drivers/watchdog/booke_wdt.c
> >> +++ b/drivers/watchdog/booke_wdt.c
> >
> > [ ... ]
> >
> >> @@ -246,6 +261,20 @@ static int __init booke_wdt_init(void)
> >>
> >>      pr_info("powerpc book-e watchdog driver loaded\n");
> >>      booke_wdt_info.firmware_version =3D cur_cpu_spec->pvr_value;
> >> +
> >> +    /*
> >> +     * 64-bit Book3E clears TSR, and with it TSR[WRS], early during b=
oot.
> >> +     * TSR is per CPU, so check all of them.
> >> +     */
> >> +    if (!IS_ENABLED(CONFIG_PPC_BOOK3E_64)) {
> >> +            bool reset =3D false;
> >> +
> >> +            booke_wdt_info.options |=3D WDIOF_CARDRESET;
> >> +            on_each_cpu(__booke_wdt_clear_reset, &reset, 1);
> >> +            if (reset)
> >> +                    booke_wdt_dev.bootstatus =3D WDIOF_CARDRESET;
> >> +    }
> >
> > [Severity: Low]
> > Can on_each_cpu() here miss CPUs that are offline or coming online
> > concurrently?
> >
> > on_each_cpu() targets only currently online CPUs and does not serialize
> > against CPU hotplug, so a secondary CPU offline at boot (for example wi=
th
> > maxcpus=3D1) is skipped.  In arch/powerpc/kernel/time.c,
> > start_cpu_decrementer() leaves TSR[WRS] untouched on secondary bringup.
> >
> > If only that skipped CPU recorded the watchdog reset, bootstatus misses
> > WDIOF_CARDRESET on this boot.  Because TSR[WRS] persists across normal
> > reboots, leaving it uncleared can also report a stale WDIOF_CARDRESET
> > after a later clean reboot once that CPU comes online.
> >
> Nothing is perfect. Unless you have an idea how to resolve this, feel
> free to ignore.
Suggestion given was to implement cpuhp_setup_state which it did not
want to do to avoid growing the series.
>
> Thanks,
> Guenter
>
>
