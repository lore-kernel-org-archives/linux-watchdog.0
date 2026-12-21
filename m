Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797886735;
	b=cFImAFCxMJm6yyANgmYyojt7SfimsNmF/eY9Zmo/WM0UDneYr6NcEprTo/nzG/s87XTK
	 RJfD9m3HnL3JiAFqA52XN1BkcByojSdMtvmYGWHDmSyDaOg36PcgttnxXbYIT5RTXFFfL
	 jC2jLTvwFZmo32fhccXfa6QwlIxeE9iQmbZvOwfMD8fgOEsHgH55nzTb6IwcsySCHfSMX
	 V+6Bnw8kE0wT/rFoz2wTnfcWKu4ALQhRuTazT3J4iV4jhTRvy0wpamA4g8DXM5vtZn6NH
	 UJloWt2rTMRSvlRFXaU6TgLIRofFctxYEwhrvPKm/OwbEZRgRiBw5X4MbGjjgips3xQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797886735;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=jHmSrinia7i3WDOTD7HZv7avJ/irt5KomMNDV/AwS4s=;
	b=x94ZNK6ryOeoPVN3Kt3ltsSDZkyuAqJhb3m1QuB9AbGmUP+u89UGF2VaVQshlPBEbIiZ
	 dme8xZWEO8Ko7gdFSkYu3DogDNxBWK8S3V1rZhDmgomJbSzHybIgsUosC6ctFQ95MoLMO
	 PIHjpn5jzX7mw733fL6yl03JfF0h7pqrGAPqbWqRlt5lbw1oiazKFmbVVwPwUXiXfU5Vg
	 dYRtyvbUUmSbmtmBtncJkO1UOgDq+Kz+zShuUn8OvIhUGWDqWMd009msHbhloEGSFOsi5
	 Ab9Hm3ZyfXNNpriyaU0jQE3VmCv1iFa3qSAdiU5nLzCfUETG3T4UUfOnbJqvSoQcRjw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=CFdjcV5o;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.43
Received: from mail-ot1-f43.google.com (mail-ot1-f43.google.com [209.85.210.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 572E6606A333
	for <linux-watchdog@vger.kernel.org>; Mon, 21 Dec 2026 20:58:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 572E6606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=CFdjcV5o
Received: by mail-ot1-f43.google.com with SMTP id 46e09a7af769-86649c36fa0so143452a34.0
        for <linux-watchdog@vger.kernel.org>; Mon, 21 Dec 2026 12:58:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797886733; cv=none;
        d=google.com; s=arc-20260327;
        b=C9/97b48cf73NDrwliu5dpK8nIxwF+1j/oPg2I25NFQ2lbbCKxJjMIigm4DDSl9Nj5
         1bXCM+/+2zSAsZjBky1aRjVp+RkTt+35f2M9tpZAdw5Q2+vkpbxPT3ZnjWN2DhxfGnEM
         vIEKROSOJWw+uQPaIPUwj436Ff7NZDinMYmEIkKyy0oVPShytMFPLJ86u6kUkLob3IVH
         l7FiJoYedFXlp7DFbyJtw/FZCCU4twLnb/SSgaWJahikjzHrtR/lmp2KDH3dASEhQv31
         21a5Xh9zr3NAXrP/US1ZD1E2KkfSNZYPaEyJKX2TgyE+N1AJhD+DZD3lAMTZKoJhWwJf
         jaLw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=jHmSrinia7i3WDOTD7HZv7avJ/irt5KomMNDV/AwS4s=;
        fh=kqo978goQ424Zfa3riPwxR84kacF98mQLsgkvvXBSsw=;
        b=h73/J650Q/lwDOZaeiKxpdFF0DGqQNmtzTjElWRTOTzTQlc8/T5+2+9J6c5R8d/Vvs
         VJEv5DYghHNn3xVsir0z9gVKbxxGZ9aXOY+8I5SIt4sx3tR4WmO3EFFei9rIkExtFxoq
         4A/8SYHeJn8JmvTs91rOKYZ0qBJPghc/+Ursyg1top/nXTPbOS/25V+K7pHg9OGlkp3i
         A2TN5eqJ85/Cm6ynuwkBdjXYz9Z65z8zoGIbx8DCkANg71Qlk8FTeRvDeoJAjX5cW2Ih
         SYeMYqIxqCbhsdDNfxFgff4KYWOZzCRJVRrknZB82B0F55Yy8Ci7YI/Z3clWKv0AfJNc
         8h6A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797886733; x=1798491533; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jHmSrinia7i3WDOTD7HZv7avJ/irt5KomMNDV/AwS4s=;
        b=CFdjcV5oU3RsODfpzOY87B6sB5BXBmvb0Y2xCOzknsKao2aGQS3iD02Jo2E8XP9z/V
         bNYFvm1XvQb/BMHmT5LBcbB8ss1KwmRh/8dWmgfdTBrFCZ4EmiCq7gcPE1By5eN//QxP
         NGfbI0gPYbYULudc2oqjueEyl0kOGKS2N/t5mHzfxRB9o4+//y+sUSVfOfS9FQtxLsHT
         Ye38lSV/JeSNA4Fp8z4tUng8mfV66WKO+fjoaGiI9nwM+y8MuZAYQucUsVAZPdRqC0A4
         K65vaxKEFo2dUUWnnj4KWTjC/QVU9yAig9EYN1MwZxm1Um5AqoLA6ImUiP/IMMntMOvc
         j0wA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797886733; x=1798491533;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jHmSrinia7i3WDOTD7HZv7avJ/irt5KomMNDV/AwS4s=;
        b=cIn7xpo8cyBIgLwRUQN63QH5WbG3I2FzrG4GAZNH4+0UHEnzeNTYSJYNXHBuIHmLpV
         yFHdgdFNBwCOt/wvhHRIEUfCZhjOO8WJIDXAKnOr89EEJmauWSin0+swSGKsJf7aOZbP
         PrmfbKn8qiJJS/8VQgdS+ATJ/aX7Umf3/BjU0/fcM7T5QigTtQWjdKsxyq30P1UlGj4X
         Cgn+i3EMBErQqNDRVlSJqrKmmQiAnWURCru4IqAQyhPv5egk40MhJbH/Apa+CxiAp9Fk
         15flQnSZsQe8G51Rez3u6bcVbcg+B/v0pdii4hyv6nmjxerFd3ITiEIFYpGU/A6Bxr8D
         mqDg==
X-Forwarded-Encrypted: i=1; AL+hErHeQDz1r1yj4bMENX9w2oLHGmyrI8Kj44HyFfKX29455LbKZcAc02mAPX53oyahtrlx/6ALYLOk42ulpYBTFw==@vger.kernel.org
X-Gm-Message-State: AB4q+uFPYMrsrk5o0916vFJI0eMHvJHD2ivNGNOEeOza25a/jh1fgfGF
	956sEwKxliRWEkiI5f5Tuuawd7dwIrzExjDRO3xjGC0GvKiAJ9SHDKt359SInHWZ7RwXpDRjujp
	zVpbq2wPNrBwX/YUqdBRUVSk3XKl3ZOYCtNIQRq46TabxA+4hCZoteiWFREM=
X-Gm-Gg: AZFdTZec8OWgLVZsrgemtDmmXHHqpiPiUJK7Ny2ye2h328nFUJDeEK3fTcrweTRGSDD
	wArTVgmG0nolkmSq91lXCBxJODy1Rmdg2gqOTXjbrm1P9/ZA38iY0TlnG0Lh3paOWEq5ifbImVI
	XK8Z9lUNtcMdwBAX/n4xihVqHqfZC4X8C0enREvQowEvkI1woGgyiJ2SpmElPYQg1qb/TyVQs5y
	NbuMRbKPO+wr6P4iO0cPLyMMMWTVoxv1pGaigzvfAaiLq8FGAlruKrgyIasqI+b32B7GKjvZ8p9
	1LShVbRQy7fr+aWRRezwDRZo6KqPgVPFcKxPfAnoBXiJeBNsjxA1nHfL0yIZNOdn/6Vb9kbg31o
	eqf+SM9g0KjPm5DxPFbAhlcTRVA8USVdiuJyhc3feRHZkkdMlhv66TIT1rjHyApzSNW7z5JWu3A
	1t7id9gqdmmlWGDAlBX8jAvZ2NjYGU5QnCMqkD
X-Received: by 2002:a05:6830:84a2:b0:864:4cf7:f4f2 with SMTP id
 46e09a7af769-8667b50c24cmr886014a34.25.1797886732873; Mon, 21 Dec 2026
 12:58:52 -0800 (PST)
X-Mailing-List: linux-watchdog@vger.kernel.org
List-Id: <linux-watchdog.vger.kernel.org>
List-Post: <mailto:linux-watchdog@vger.kernel.org>
List-Help: <mailto:linux-watchdog+help@vger.kernel.org>
List-Subscribe: <mailto:linux-watchdog+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-watchdog+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-watchdog+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216182337.2106581-1-mrungta@google.com> <20261216182337.2106581-2-mrungta@google.com>
 <86zeu4tfge.wl-maz@kernel.org>
In-Reply-To: <86zeu4tfge.wl-maz@kernel.org>
From: Mayank Rungta <mrungta@google.com>
Date: Mon, 21 Dec 2026 12:58:40 -0800
X-Gm-Features: Aa3M54q7tikr8BFNok73_uBYuRYjMXHcb09w59Vw64FuFltGcvSqtscFMUyoROw
Message-ID: <CABz7rdDUE1GXB3BhH44VuZwSC_RGBPOC=-u75hjJYj_yMyYN2g@mail.gmail.com>
Subject: Re: [PATCH v5 1/5] irqchip/gic-v3: Make NMI EOI safe against
 concurrent affinity updates
To: Marc Zyngier <maz@kernel.org>
Cc: Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>, 
	Wim Van Sebroeck <wim@linux-watchdog.org>, Guenter Roeck <linux@roeck-us.net>, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	linux-arm-msm@vger.kernel.org, linux-watchdog@vger.kernel.org, 
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, Douglas Anderson <dianders@chromium.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 1:38=E2=80=AFAM Marc Zyngier <maz@kernel.org> wrote=
:
> [...]
> > @@ -660,13 +660,17 @@ static bool gic_arm64_erratum_2941627_needed(stru=
ct irq_data *d)
> >       range =3D get_intid_range(d);
> >
> >       /*
> > -      * The workaround is needed if the IRQ is an SPI and
> > -      * the target cpu is different from the one we are
> > -      * executing on.
> > +      * The workaround is needed if the IRQ is an SPI and the target C=
PU is
> > +      * different from the one we are executing on. Because handle_fas=
teoi_nmi()
> > +      * invokes EOI without desc->lock, a migratable (non-per-CPU) SPI=
 NMI can
> > +      * race with gic_set_affinity(); always apply the workaround in t=
hat case
> > +      * to avoid reading effective_affinity locklessly (IRQD_PER_CPU i=
s
> > +      * immutable while active).
> >        */
> >       return (range =3D=3D SPI_RANGE || range =3D=3D ESPI_RANGE) &&
> > -             !cpumask_test_cpu(raw_smp_processor_id(),
> > -                               irq_data_get_effective_affinity_mask(d)=
);
> > +             ((in_nmi() && !data_race(irqd_is_per_cpu(d))) ||
> > +              !cpumask_test_cpu(raw_smp_processor_id(),
> > +                                irq_data_get_effective_affinity_mask(d=
)));
>
> I don't really see what the irqd_is_per_cpu() check buys us. NMIs are
> rare and few, SPI NMIs are almost non-existent, and those that would
> eventually be global are a count of exactly *one*.
>
> Please keep things simple.
>

Makes sense. I will drop the irqd_is_per_cpu() check and simplify this
to just in_nmi() in v6.

> >  }
> >
> >  static void gic_eoi_irq(struct irq_data *d)
> > @@ -688,10 +692,12 @@ static void gic_eoi_irq(struct irq_data *d)
> >  static void gic_eoimode1_eoi_irq(struct irq_data *d)
> >  {
> >       /*
> > -      * No need to deactivate an LPI, or an interrupt that
> > -      * is getting forwarded to a vcpu.
> > +      * No need to deactivate an LPI, or an interrupt that is getting
> > +      * forwarded to a vcpu. Use data_race() because handle_fasteoi_nm=
i()
> > +      * runs EOI without desc->lock while sibling state bits may updat=
e
> > +      * concurrently (e.g. during affinity migration).
> >        */
> > -     if (irqd_to_hwirq(d) >=3D 8192 || irqd_is_forwarded_to_vcpu(d))
> > +     if (irqd_to_hwirq(d) >=3D 8192 || data_race(irqd_is_forwarded_to_=
vcpu(d)))
> >               return;
>
> As I said above, I don't think this belongs here. Either the helpers
> are always safe and the annotation belongs to the helper, or this
> isn't safe at all.
>

Understood. I will drop the data_race() annotations from irq-gic-v3.c
and leave gic_eoimode1_eoi_irq() untouched. I'll defer to Thomas on
whether the helper in include/linux/irq.h should be annotated.

Thanks,
Mayank
