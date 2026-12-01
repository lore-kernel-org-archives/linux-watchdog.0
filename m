Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796145582;
	b=L5BaE/z/ZIKmDZDcO3tX09626ViZkCCn9tNDUEH0BDzcVcI1gggWodTEU6Za9NY2If16
	 FxSMuHiPKUvXOtV2gNMVWoy1AOQerWoOBNHd/OQQFTlGh3rlBlwgpX7/mDndyimDvJU8Q
	 DJzc6Mo2Fmh+uHHx+ar8XGYLLX9PuENjkCx+VizmeRW5WkW9AKNhoP2dHU6yMu3paoA9s
	 92PK4QE8G9WvID1H7Z938dq5VzUq2PcrO0z0aJceYE8KzIRma2NT1/CL4sqcwZaZf/t1u
	 oc/f/IZp5BRoAwKswIcQKHgDcgZbYM9bjtFPuuZVohRk2Y+Xz3p2dIZHv7lZiDGMXAA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796145582;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=aYEEZWKWWsI7b/6Uxc3sdJVqARJ4vsE/vuqIJ16bOeQ=;
	b=Ss42OLK8ir9K50C53BiC8LbvB1TG+o1Zm7vB3SFHNRyOb6HzjwLY3SA+7oB21bRxA/R/
	 OJx38RvX9r67f2BFE8QTlY0d+pNxJ9lvfwN0auBB84x3bChNsykv5ExYgUBIfUKRqKVOd
	 i35mzERJw3UUMPuf/9P0X2ao53yZGZvy8yw59SJBP6Q6YFJniDtzHnIZZeuJelY8zHdGP
	 xwp44OTuhO7bTfL4z1eu9O+qPzcw+yymiOQFkoCZIli5bT460cmoZXx3jbvOXA3nOXE4w
	 ihcPEykh18SjtzeZWnrygme6Y7jET426faw8jtA9bJw7Asgq9fIyHOdJRv6UXGig08A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Tw6BFTlf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.180
Received: from mail-qt1-f180.google.com (mail-qt1-f180.google.com [209.85.160.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41027606A682
	for <linux-watchdog@vger.kernel.org>; Tue,  1 Dec 2026 17:19:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41027606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Tw6BFTlf
Received: by mail-qt1-f180.google.com with SMTP id d75a77b69052e-54492d8a988so3025231cf.0
        for <linux-watchdog@vger.kernel.org>; Tue, 01 Dec 2026 09:19:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796145580; cv=none;
        d=google.com; s=arc-20260327;
        b=BR611df6lysf7+/SjDLBkDbWEokiQQqc43O4KH2uI3/n86c6/oRw2CRb7fJ4TZfx9n
         jJg/vHQW5pjI/9hmvIx0rXT+0RRsPqLqfsP+eX5WsmwuPQ+1bUlkXG0GGWh3cW0VA3iY
         wQVdCgxPYLeMYLZpvzFehktS+Wkqb9Oh4AhVP6beXwni49sYstT278Hvpuvh6zC2l4Ac
         VIQLPPZ9KdlP8y8ZhWKqqjzXlOCzW9InVvMRF2+L5CC4eBhNZfFPbg6aES9rrEmUNKIw
         PaKegLM4BYI9r/5QLmgBbmJ0sv+AobQqwz4Kl9scl0B/ht+7ZYa+zCSZJCoC2Vb+Kr8q
         zl7A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=aYEEZWKWWsI7b/6Uxc3sdJVqARJ4vsE/vuqIJ16bOeQ=;
        fh=ldHPj0/FKxphNjdy5w3J21g7xdB9hV1IGTRLkbwLFQI=;
        b=Wo9vxpbzzTevnxePxLAkdd0dGSvR2kj0BTttzuuI8xAYjYNoZt1j1YsasgErH6MW/8
         oEtQzwAJsxYb2QEeLX1rnPrGFowRrbXNDbj+Bj5rs+K487JNn5uU0v7O740y7CA1VG2m
         d9Ut0LYAilmqws5E465N8Y2BOgdwjTL1tDbuInyH1fcQrdv3FBPPDMRKajykHErgVhvk
         WIE5oNLNgXqX/TTkltiS8JU7bqekpv6rboEQXbXU0evsN5Lsb949H0OHQWlGJp1Hy0l2
         hB1kB4i3mM9CKg5Ej8/uyIAhKxIsPaD8GIgcN2fQySuKDXca1ffw/T0iYAsjktGetI43
         eitQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796145580; x=1796750380; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=aYEEZWKWWsI7b/6Uxc3sdJVqARJ4vsE/vuqIJ16bOeQ=;
        b=Tw6BFTlfrJUbEagccpLsFGi9gMlJl6kcRnC5XqxTWwfFv3E3KD/OBGNia+5d2F0GuB
         tk19vH9+q1SNqBD1clCGPzBoZOGtamrdTckRdnuX4z/kN2fCzefHDth7kcEty0TexjUc
         y+Qz5uwp3r2oMN3qGQLXCVeFjVQrRnwAld7ZJer608CPhcxG+scZ/cxWVgZD6Rv/4/We
         vVipQvZU1lPqmKt+FEi/FLBoNjqWo9yjNdSy8lMBV/FC31MowLO83tOe2jM69UPjTKgh
         GZFrS7t8OK8bHwm0t5HovP+8YloHGFPp7RmmVRoAV9mMTaBhlpKytokVIKaLDyAt07eN
         u5aA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796145580; x=1796750380;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aYEEZWKWWsI7b/6Uxc3sdJVqARJ4vsE/vuqIJ16bOeQ=;
        b=YhmM/SoBRWBIfyuaW7A6F7I5uGkvQbp/PIs/OEwnr+jyEYYoUk8otqG8UgtpeuPEY/
         0oxLRL49wk+F4kwOzkPtvO/zL3ZfB97zXvbT5S8lwGrH+zorNEeFZzihxPfXRWFKzf9M
         9dqXvTTSPwKgXY289/DUIaygTrnzEkeaB1U4WDiPcCJ3vfHVIcO9JkqN8fh/SQ8SXjsd
         0mK5xMJFiB8ZyaSQBPMQvjhZITiLHH3vNbsHIAf1eV1n/vhbZwc1d+P1IC+1lrnsJWeW
         ctp/I+QRCc5zulub7w0FzqxBPdeMBc4FMTm8zNCPIiGO9y3BInKBuSO/StllT4vSjq7v
         LT3A==
X-Forwarded-Encrypted: i=1; AL+hErEpFwtU7CPwCUN30xqJoWG5hLxoeD4AOmMPS2msQS+rHrQV+bmrcLbU3F+t3dA1NxZMEqzKKwf/+y6nb/50hA==@vger.kernel.org
X-Gm-Message-State: APuU4Z/KyEmV39jDnhl97n8VNV3RiHW5Rg31p+nX7hmjhGySO1iLVO2R
	kREsSN3cP27iC49cqh1CDkZvVMMN2PgqogaF/dsSBI9lvQ5Pz6ZsF/U1Afo37VamZh0krCCRqtK
	gtcTXrQgESXdD5TTDyVZpJee4VFCpD++QsT0UfQ6x
X-Gm-Gg: AZFdTZcdMCUc6PE3r1JJBDbyy2ieVde5czEea1Nf+O98p3rWJjVxnjQT6k5gF7zqZ7/
	WrChc4H7I9TeOHR3hT3dvWDxWJtNisfDa7flrfiG5rUok8UbU1B9iGBKTIZNTXhAzxEZpY1/ziX
	odBJgr//FxI4oi+mLsjA8xNLwqg4CsHsBm7TZ7CP6gywzUJ3heZUNzhnZ7YjYZc16tleAeBhSOP
	5c7n+bkHHKsskKC0Sqp/FM6b9sv45NtAyUE4LR5uKJb5BiezlLtd0HigpqHR7um7Sq+uh5Mykc5
	PNTL7YSwnOa1fJBt+pNldZ/1H5JK8QyhXxddsnnufvRW3rGxYWMj3B6YCtVf2lgAl2CnhD/uBOS
	JU2KeA7e6kdTz02rl7bLQKnb0Mz6ran9xrwqk6JEZHfrstZQAEW1oK4hZ8ycCWurAnCc=
X-Received: by 2002:a05:622a:4010:b0:532:9220:a9ae with SMTP id
 d75a77b69052e-55d8818abdbmr175650201cf.6.1796145579573; Tue, 01 Dec 2026
 09:19:39 -0800 (PST)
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
In-Reply-To: <122533eb-1d79-44d9-85c2-5b7977f02f08@roeck-us.net>
From: Ian Rogers <irogers@google.com>
Date: Tue, 1 Dec 2026 09:19:27 -0800
X-Gm-Features: Aa3M54qQuW7fPW-XSLnyrQfpjO10sirIHFlO-PEK6CGIINy1zzqcAtZYE7uG7mA
Message-ID: <CAP-5=fW841OMppUnPFhQHruMJdgJvKQtbCN9SPCp_kDrwu3z5g@mail.gmail.com>
Subject: Re: [PATCH 2/5] watchdog: bd96801_wdt: Set .owner = THIS_MODULE in watchdog_ops
To: Guenter Roeck <linux@roeck-us.net>
Cc: Matti Vaittinen <mazziesaccount@gmail.com>, Wim Van Sebroeck <wim@linux-watchdog.org>, 
	Nathan Chancellor <nathan@kernel.org>, linux-watchdog@vger.kernel.org, llvm@lists.linux.dev, 
	linux-kernel@vger.kernel.org, Lee Jones <lee@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 8:19=E2=80=AFAM Guenter Roeck <linux@roeck-us.net> w=
rote:
>
> On 12/1/26 00:03, Matti Vaittinen wrote:
> > On 01/12/2026 00:54, Ian Rogers wrote:
> >> watchdog_open() calls try_module_get(wdd->ops->owner) to prevent the
> >> watchdog driver module from being unloaded while /dev/watchdog is open=
,
> >> and watchdog_release() calls module_put(wdd->ops->owner). Because
> >> try_module_get(NULL) succeeds without incrementing any module referenc=
e
> >> count, omitting .owner =3D THIS_MODULE allows the module to be unloade=
d
> >> while the watchdog character device is open.
> >>
> >> Set .owner =3D THIS_MODULE in bd96801_wdt_ops, found with Clang's
> >> require_explicit_initialization attribute.
> >>
> >> Fixes: 09dad69757b6 ("watchdog: ROHM BD96801 PMIC WDG driver")
> >> Signed-off-by: Ian Rogers <irogers@google.com>
> >
> > Reviewed-by: Matti Vaittinen <mazziesaccount@gmail.com>
> >
> > Thanks a lot!
> >
> > This made me wonder, would it be possible to do some macro-magic so the=
 .owner was automatically set upon driver registration to wdg-core, when dr=
iver is built as a module?
> >
>
> Possibly, either by defining a macro such as DEFINE_WATCHDOG_OPS,
> or by moving ownership out of watchdog_ops (no idea though if/how
> that might work, and it sounds complicated).
>
> It might be simpler to just add a check into the watchdog core
> and ensure that the owner is set when a watchdog is registered.

Hi Matti, Guenter,

Thanks for the review and for applying the series (and fixing up the
extra Fixes tag on patch 1)!

For preventing missing .owner in struct watchdog_ops going forward:
__must_init (wrapping Clang's require_explicit_initialization attribute)
just landed in driver-core-next / linux-next for v7.5:
https://lore.kernel.org/lkml/20261119192520.1983406-1-irogers@google.com/

Once that reaches v7.5-rc1, adding __must_init to
struct watchdog_ops::owner will catch any driver that omits .owner at
compile time on Clang 20+, including built-in or unprobed drivers where
a runtime check on registration wouldn't catch a NULL owner. I can send
that one-line follow-up patch once the macro is in mainline.

Thanks,
Ian


> Thanks,
> Guenter
>
