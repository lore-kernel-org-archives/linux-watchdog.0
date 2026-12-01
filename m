Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796148175;
	b=Bi1LousUvtUbTuRr5xyYZjFNPDqlwJTzsWXQOen2T5X6iPJ7AEVgUxUKZ9Di/UCxykTN
	 xd9J0cwQkWeXEgM6L6pjfvi8NgdYWJjha9kv+nFZFsuFDB87kIGzfWRf0dWVUrM3ibp31
	 2Vuuzmge4Wt+RYudfG2zymuDo/j1jdD6/R6e/jNZRzVV6hkUgGJmpQaA74hzR5KYJvXeU
	 TI9nQEjJcIxK4hmmExzoADidHQEWqbve0nbffunJgZzPOJxoGFwfWbru0p5qMKXxWP7cC
	 dpt2Si24qOIL/kIJUylWcPiRxSh2C2cNrmpjKfCupg32rKkbDYqBbPWvQbly6jwxaMg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796148175;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=9fY6RIcr/203G+SG0My8HukC3pxPZ29sxLdM45Eqh6o=;
	b=THsy34bZiUpqUiVH9L8SJKltyL+yx7OZYm5VOP4VBMH8R2FnaIUelzIWlPYklNWrfnOb
	 JZ9s0wIIOOYo8d/W8bQq/63N72vYYH4YJ+h3YeOSP7q/NKVjcKdzgyQVUqapk/h2lxd+C
	 cp75jpxdednBpeloIuAmH8dQXqwihfBKYF8hJXNH+o42igfruNG4y9CXULB3v3ZvEsOkm
	 tB4HvkAiDvs3MZrud9QqMMWnHQLgmnTVg7dSbVH02DqjdJD4/nMYXUCjQHR6EfN/rBDQx
	 xDyWHdvfL9l3x3up3OUiK6QxvqxtmvwcupxqtstWQblI10e/sKtUrfANmuqBY5bYdNw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=aPOe68Qe;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.177
Received: from mail-qt1-f177.google.com (mail-qt1-f177.google.com [209.85.160.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1A9F606A322
	for <linux-watchdog@vger.kernel.org>; Tue,  1 Dec 2026 18:02:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1A9F606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=aPOe68Qe
Received: by mail-qt1-f177.google.com with SMTP id d75a77b69052e-54492d8a988so3041641cf.0
        for <linux-watchdog@vger.kernel.org>; Tue, 01 Dec 2026 10:02:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796148174; cv=none;
        d=google.com; s=arc-20260327;
        b=UTqwfzw60DrWBXWZvm17LrNHMtu4xf7nky1pitQtW/lXjPdjamKmOYXWuLvuecV6Tt
         dlznsU3UjTMmfMIZjrvNNvXecnlVmvwDSHbikLugH/iBZdfPiO6VB0YbIForeDteOhWQ
         oX+07X72W5/aScRHs8M7VkTzaKOUXm2wovhxR+qSOwrabJQqSkByx1UQ9KsLJ/A1M58w
         d1AhK8qcckOjsxglYqIw2B2vEi1HdHk7pznRPdkIIR3qXprcOM57lXW8Xfzf3pj7vAwp
         Jox4ZsDiHP9/n0g7xmMZ79Y1iXQL+BHQxh8mlQBmp+qcGswti4SbqdCF4X0LXijFgvVN
         kFhw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=9fY6RIcr/203G+SG0My8HukC3pxPZ29sxLdM45Eqh6o=;
        fh=7G5aipvuhDNEZX1dQ6LdojAEsaLjpLAiXUmhaOJh5u4=;
        b=asVw6mECsXlnEdkNWD+DG+c5mXabqHpMCFtmz7uWlyOkR0QiexvmUwvK2oMEXzNmot
         BjDbW+HltVGNc0omOH9a/FHl+nBvLsZRTHeZHaCFMEPjJWkgiZAz+pLr/DAdZEsTv64B
         TUd/mjz70oSHf/QdYjT0AhOACQt/H+xf8L/V+FTjXWV/44ZZcJ6Crcgjpo29HzOT21pR
         3cDxjhToZVnnHC3QdXRFtxR3X8ZH175L1WKrnoYIE2kKfrTy/N89Iz2wajwRdhrgFazU
         atbZ+VmWxGupRbFm2FwJupsGweGrNE+V9DZN6jOV56hDTMYVQSID5aw+tXdZzDml97gP
         XZzA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796148174; x=1796752974; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9fY6RIcr/203G+SG0My8HukC3pxPZ29sxLdM45Eqh6o=;
        b=aPOe68Qe8YoJ1J/LkbzETQktpFjiilu0qNKGNoLobSAe11XglK7P+9IS61ynDrZCCJ
         IUmkSIvTj4H+eect6fnOyy6WQp4uvTU7/JKyjbTmss0GMuOw7OE1p4bJ5VJFLhVCx+wR
         zVXT0LKoECw8h1k1q1vpidnhm+z0zO7epK0Jqn/8MagXdKNXda3G8W2DQj+Al6wML5la
         XTRdHUOxJnpfXRTW5w2UzSwtlhvOtZL258KBo+TbQhq9dUxzVhGefGhIt20J9uU+qoyL
         ZFoeWoW+A+Xvluwr4qRX6I+ci4eTYjoZG5nPWFT3WY3eL4tTdv6RpTwEHUVQaxGUGnz8
         R7yg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796148174; x=1796752974;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9fY6RIcr/203G+SG0My8HukC3pxPZ29sxLdM45Eqh6o=;
        b=FC04iRLpmuTU5h/5tTIUDF9EXk93gQu+wA/0rkLdh6FfXRlLAKa018g4mP/V62jGse
         6pcAmNrIuiQPCzc0BP0k4nC/CaL67JewHy49pVtESK7hbzzjbpLx/s5zHRVxBAyJmH5e
         Gw/WtNpX3Xw8BWgiHf843MreySsUNkojAicN0dYWsBZ5SnGGaOBfZs11/rDb5mVfEVn7
         fMR1XbJpJtF6hvU0Feoig8xNin12I4XRSFtfA/c7M+kIFu41ed9BdJRb2+DRdJxLgoW0
         5RGtj8gac0Z4wvDCSzY5BGsvFLCXsGHNw+lG94Xvbls7kbTb0tSb0MRY428CEORqfnGd
         Tifw==
X-Forwarded-Encrypted: i=1; AL+hErEHTA9fNQM31J01M7r18+lTxQMPVhyNJpYKBXmLiTKf358I3p8hTFS5sSf5V7x+/CD4CujCMSQ4usW08aKamA==@vger.kernel.org
X-Gm-Message-State: APuU4Z8hxKVZiJZ7f8qcXxLF3YXdztQ5Vvcl8ICQsDVccKgvTEbB1n4z
	VIwgqbPpAoSvV8KAM3ShmuWD1sDbGlQ9JQl69+ufu9YmsqOa+P7JWkaT7VzsI9+KGZeRd1/maad
	aqxZBtWzucLwVXA4jsp4FXMZQv6KY0RyDLXG8qrIL
X-Gm-Gg: AZFdTZd2bwtKGstoL9mCqb4NQQQ5hfFHcXgz5up84A/DbSoYmJJLk4zFoK6BAwzBWL1
	GoOicb9e3vlk3SFjayXKDsAfrdSR4WqLhMagdn7wcS78vnTc+XtXRE3KqTaJuBocG2lBSy71OTt
	Xohk4Ymf713HW3qVtbH6hOPo8KuY6++DOxK/1hLiQQNaCpz6vNSvbS2499jXqr4UrjqqT3WDCGO
	YkET1NmwHPh4ZkNv2uYgNY7IzzroqCQkucYACz3zmAD/sF/tpq9Tzo0HL/CixjKDVVwbph4GhuJ
	kZKvPbmLMRMlmXApobHfXYHAhvLBCdonezCll4l40oxU9yrV3WHo07AJAO7bErrRXQfCWWdMReq
	0OxbPci37Q5GoyDtds300INRx8lrOIWjxOw57+IlQE+llTDowioqsguoBr6tUvTy9rbQ=
X-Received: by 2002:a05:622a:820f:b0:55d:c011:7a75 with SMTP id
 d75a77b69052e-55dc0117cb4mr84295901cf.10.1796148173129; Tue, 01 Dec 2026
 10:02:53 -0800 (PST)
X-Mailing-List: linux-watchdog@vger.kernel.org
List-Id: <linux-watchdog.vger.kernel.org>
List-Post: <mailto:linux-watchdog@vger.kernel.org>
List-Help: <mailto:linux-watchdog+help@vger.kernel.org>
List-Subscribe: <mailto:linux-watchdog+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-watchdog+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-watchdog+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130225410.98349-1-irogers@google.com> <20261130225410.98349-3-irogers@google.com>
 <91a23265-b2ae-4ed0-9593-d31d19a62b72@gmail.com> <122533eb-1d79-44d9-85c2-5b7977f02f08@roeck-us.net>
 <CAP-5=fW841OMppUnPFhQHruMJdgJvKQtbCN9SPCp_kDrwu3z5g@mail.gmail.com> <58ddcba6-d1be-4c4c-987d-eb7170dc716b@gmail.com>
In-Reply-To: <58ddcba6-d1be-4c4c-987d-eb7170dc716b@gmail.com>
From: Ian Rogers <irogers@google.com>
Date: Tue, 1 Dec 2026 10:02:41 -0800
X-Gm-Features: Aa3M54q53tYlyygF6z7nMX5KgDrNj-mveL37Uw3ablZQj7Ir9xEUlhT_EOf5le4
Message-ID: <CAP-5=fX4D3__103FD=LFoUF1khdGEWthehyUi-GvS-=AbtYtyA@mail.gmail.com>
Subject: Re: [PATCH 2/5] watchdog: bd96801_wdt: Set .owner = THIS_MODULE in watchdog_ops
To: Matti Vaittinen <mazziesaccount@gmail.com>
Cc: Guenter Roeck <linux@roeck-us.net>, Wim Van Sebroeck <wim@linux-watchdog.org>, 
	Nathan Chancellor <nathan@kernel.org>, linux-watchdog@vger.kernel.org, llvm@lists.linux.dev, 
	linux-kernel@vger.kernel.org, Lee Jones <lee@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 9:43=E2=80=AFAM Matti Vaittinen <mazziesaccount@gmai=
l.com> wrote:
>
> On 01/12/2026 19:19, Ian Rogers wrote:
> > On Tue, Dec 1, 2026 at 8:19=E2=80=AFAM Guenter Roeck <linux@roeck-us.ne=
t> wrote:
> >>
> >> On 12/1/26 00:03, Matti Vaittinen wrote:
> >>> On 01/12/2026 00:54, Ian Rogers wrote:
> >>>> watchdog_open() calls try_module_get(wdd->ops->owner) to prevent the
> >>>> watchdog driver module from being unloaded while /dev/watchdog is op=
en,
> >>>> and watchdog_release() calls module_put(wdd->ops->owner). Because
> >>>> try_module_get(NULL) succeeds without incrementing any module refere=
nce
> >>>> count, omitting .owner =3D THIS_MODULE allows the module to be unloa=
ded
> >>>> while the watchdog character device is open.
> >>>>
> >>>> Set .owner =3D THIS_MODULE in bd96801_wdt_ops, found with Clang's
> >>>> require_explicit_initialization attribute.
> >>>>
> >>>> Fixes: 09dad69757b6 ("watchdog: ROHM BD96801 PMIC WDG driver")
> >>>> Signed-off-by: Ian Rogers <irogers@google.com>
> >>>
> >>> Reviewed-by: Matti Vaittinen <mazziesaccount@gmail.com>
> >>>
> >>> Thanks a lot!
> >>>
> >>> This made me wonder, would it be possible to do some macro-magic so t=
he .owner was automatically set upon driver registration to wdg-core, when =
driver is built as a module?
> >>>
> >>
> >> Possibly, either by defining a macro such as DEFINE_WATCHDOG_OPS,
> >> or by moving ownership out of watchdog_ops (no idea though if/how
> >> that might work, and it sounds complicated).
>
> I was thinking something like renaming
> devm_watchdog_register_device() to
> __devm_watchdog_register_device()
>
> and adding a macro
> #define devm_watchdog_register_device(...)
>
> which fills the .owner with THIS_MODULE and calls the
> __devm_watchdog_register_device().
>
> Not sure how big of a hassle that would be though.
>
> >>
> >> It might be simpler to just add a check into the watchdog core
> >> and ensure that the owner is set when a watchdog is registered.
>
> I was considering this but if I understand it right, omitting setting
> the .owner is legitimate when driver is built-in. I couldn't figure out
> how the core could check if driver doing the registration was built as a
> module.
>
> >
> > Hi Matti, Guenter,
> >
> > Thanks for the review and for applying the series (and fixing up the
> > extra Fixes tag on patch 1)!
> >
> > For preventing missing .owner in struct watchdog_ops going forward:
> > __must_init (wrapping Clang's require_explicit_initialization attribute=
)
> > just landed in driver-core-next / linux-next for v7.5:
> > https://lore.kernel.org/lkml/20261119192520.1983406-1-irogers@google.co=
m/
> >
> > Once that reaches v7.5-rc1, adding __must_init to
> > struct watchdog_ops::owner will catch any driver that omits .owner at
> > compile time on Clang 20+, including built-in or unprobed drivers where
> > a runtime check on registration wouldn't catch a NULL owner. I can send
> > that one-line follow-up patch once the macro is in mainline.
>
> Does this work if there are drivers which can't be build as modules, and
> which are omitting the initialization (assuming that's allowed)? If yes,
> I am all for it. Do you know if there is a gcc equivalent?

Sadly there isn't a gcc equivalent yet. With __must_init you can't
omit the initialization but you can initialize to NULL, which at least
requires a conscious decision that you want to omit the
initialization. You can use __must_init on structs in kernel and
module code.

Thanks,
Ian

> Yours,
>         -- Matti
>
> --
> Matti Vaittinen
> Linux kernel developer at ROHM Semiconductor
> Oulu Finland
>
> ~~ When things go utterly wrong vim users can always type :help! ~~
