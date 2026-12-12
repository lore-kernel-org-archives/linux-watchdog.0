Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797037682;
	b=Q5nD9pE4x/354rVO3TW2DgSQ9pwnqk+YZDxrbLQhiT4I0YAKY8/4EoeteK+BSt6yg9Q4
	 7uzt0YY2iVsG0DehRhBBL8lh8WkOZZCv5Sowum49mLayiI4l77gW33z54N0C7H8GPpKx0
	 DwtfZOzyZABrnqjKxOF88vyGqzhkMIznj824bWEUIu5XImw8jLQEl9YCDOIjW47ijAyFb
	 GrE3k/qNPEPpFthQ4Da3NIj8EjoQwMW592worPvSyusy42vRyPMLZalzOj1FiaoBWThgh
	 3YkkFM2IXeplVap6uJnbkNmPYhDdGbcXbKMc0upOf5EPcAcjf3+RxNMFcvrmx8e7rBQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797037682;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=iYbww7JWNDpQuMfWl4sEPLOlRadpWYu1kGokr6EJZ+E=;
	b=the/1cToUvu6FaIze+y4vH+SIYlQZ/38aeOnEz9ntmZ0FV44MWX1Tsf2Kj8n+tg6gq61
	 Rvoa9v0m0D8DNqQZAQMit0fxvG4TkzwOmhSPREjSADOsZBB7QCVxPnFRr+HrvSjnWJHO3
	 sXthCPYBd3qGkX5sUFrBB87R4ZFDuYunH8ppxDgORGUZPZpuSH8HfRaGiA9WwkvwYPy3u
	 GDMSE6D0J58v1skl4BCSaTXs6X1ZItm/pv5Jn9HNWXKaue7s64pDqzBIN6mJMxQ3QcZIP
	 Qh+zAlOKOIEacLgoIU214zwJp9WdmL0qf6WxOhKjTu3ux9/kVKLyfx4x/39c0RnYSjQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=WLefh6HZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.48
Received: from mail-oo1-f48.google.com (mail-oo1-f48.google.com [209.85.161.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD8A5606A31A
	for <linux-watchdog@vger.kernel.org>; Sat, 12 Dec 2026 01:08:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD8A5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=WLefh6HZ
Received: by mail-oo1-f48.google.com with SMTP id 006d021491bc7-71c590bc244so266181eaf.3
        for <linux-watchdog@vger.kernel.org>; Fri, 11 Dec 2026 17:08:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797037681; cv=none;
        d=google.com; s=arc-20260327;
        b=g9ZXAZcmj8HkI5/iITwbn+yxijzxI6gH4hejvlk/m8ltIBSCA2MClmUxPyd1QL/8yF
         UDx5APfR1dmQWhGMMKTfrAk0GdCiNTk9HB5s4yWYMoQMYG4c6YIjlehuhdbDQSb9bVZX
         ttzOLUr54CNMMeI7wrzt462CPK+p/ajz5oYUR70TpHMar0illyx/+f6SADaIepZqc/mF
         +pQ2MHJ2T6iEw1zyQCmiZw+Qar1lOzGOxdI3Q53MDRoXxa9QouDqhDJ5/Fj2yivs3A0v
         yZO5/ldhbY5nAY72UTM+RvQ4rFeAXWnKWAa9f+sxm3wZc76xpKGpW9Lshh4Q+qRpct5q
         KtMw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=iYbww7JWNDpQuMfWl4sEPLOlRadpWYu1kGokr6EJZ+E=;
        fh=zd1V6YbkTl0YUwLrwlhz6+BOlJRI5qWKk14yjB0EhA0=;
        b=JUDGitQCuCxm0O3nNox6nJpa4Km275lhNmhAKszkXt5gwvRQMT3TpUWD5rAoMDYCbF
         ImzgZIUmrDwBwEy9x1b+7ICFMsxGSb+tWFJD/dvDr+gcn8/kVYKSQPueYEwvMHYIZ2kd
         Gzrn3EtpTQXEOqr9EidU+qfXLIhrd8rhWC5E8DhYwGK5Uk6GeXrMbw3M+ySNn1/Vyc+R
         VqFQdgmR9Ej0HCC8Akg81IXYaCqtR7al8bqGh9E2aEWUJHbVXS/A99cIptFe85MEzbFi
         8EAPMyreY/1AOmmq1TEp+8qbSd3/lJ5QcaDiZ/FuMYQkcE1RJ6LDmGH4mqmbVsnLp3s5
         U06Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797037681; x=1797642481; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=iYbww7JWNDpQuMfWl4sEPLOlRadpWYu1kGokr6EJZ+E=;
        b=WLefh6HZjqSOBq4slPpoe98uRpRsRDM/NfttZfD7ISvOATB/jgrGmxZJwa9d13Jg06
         AfQrHbMY3FDnd6oTN5VkiEbyqGJ3tMJzaNU+13swt3midJWScM7oZDRcXcx5jdIcqar7
         MhzFyMPT8i7ByvOQduLgwhDBMURvy78tifSAU1KDr0nGzu7ZTB/TPbAOsYod+6nWXz44
         ITYiOzjomSDmMmgVTXh5qoiVpH+nh2tT1IWKM+7bzzxJkCRsqUcFn1K/VMJfynanPpu6
         /ViKr0odkku7Qwq7s4V97NBu9ezwUnZ9LhtTl2dvUYnZNOrH81NseONHrP0M5/BsGvcT
         D+Vg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797037681; x=1797642481;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iYbww7JWNDpQuMfWl4sEPLOlRadpWYu1kGokr6EJZ+E=;
        b=2jxcKdSQ8Q+ffhS04rNwRZvq1PBFZ5YzVD9Ptql/Q7NFiqNMEsjEEmXrSircSBoV/l
         efUEQCvQBbOFA1B444KXOr4GAYbH+2xBlX5VrnXtCo3bLvFO/gj+8X5kINNYkxUiQl13
         MI4qOUa/qn784eVIKmGrF0lrLD0+tWVToPmvPyXR8aIWgnG10b2AKaYLiA5Zw2/BZ9Co
         HRLW+KFuFldKBOQ/lT+JgUG024g70iX0KGMXDLB4/NQXuA+T30H90V675DnfrlwBWCzx
         8umepfcXnI8wDWZYLHwUiPX9AnSmGe91nYAMEs8DJ98wBiLVHsjCD4XSyPFMWvQdeFQ5
         dznA==
X-Forwarded-Encrypted: i=1; AL+hErHDmYMXHTS2b0jXMWIsvhwIEtjICGS5CgVf/bE7yMz5L+TlAunbHxAIQJSEVyeNfBsES8peSqjX+CHA6hu6uQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z/E/d2xNNCXg31Fl25AfhOnxvwUYh5Ocl8b+Eul1HCMFFaXvRXY
	FACLLVz0v3URcN2W91xmXdu6qKSPQu50tFXycIARLbpg+RaYjBt2zH6/N5nf93Y78JyBEQz7Ql+
	zAnpVyxQv1Tlln5fcl1seXomdDQ3N9rIG9CAuOd5X
X-Gm-Gg: AZFdTZdHbBbL8hhN8z13W4ryrDSOz89bXyYIYLoDR3U/yhdXEfUq0PvxddHGQho9wD4
	utEPyh0unjbB0magg/douNdAlTNBgIV8Ghrwi2dK0+jg3EZ25hA/rB1hc8q7lsvJ1XCs/n8K/iH
	5WltpM1k7MwysSEXFqyACNiTyNg2vbBhIf4/UOZ8PCdHM0oJKnfXIojQAYguDWkLYfXOwo8GpZK
	DnSJWHMU2fU5HMDspYQRYYSvbPahX53v353hqYjvZn+Ro6gxhrjtN+voQbbZpYeg13Jm023tslO
	JaPHyJvcF4jgS7jX9ttdlNaRUV/vQLdp65mE08z36pzKvbkjEpwJJxZ00+gbyMXGwDehIcss/QF
	wUizkXlrGvunfU2tSsBSPZCBPp3tC+I2BHCMduklTviIO9yVoeapMBp6elq8Htk0/aKbLRJP0fM
	xib3LgpxsUB8DFyA==
X-Received: by 2002:a05:6820:210:b0:71b:416d:eb26 with SMTP id
 006d021491bc7-71c4cf03bfdmr3709431eaf.24.1797037680373; Fri, 11 Dec 2026
 17:08:00 -0800 (PST)
X-Mailing-List: linux-watchdog@vger.kernel.org
List-Id: <linux-watchdog.vger.kernel.org>
List-Post: <mailto:linux-watchdog@vger.kernel.org>
List-Help: <mailto:linux-watchdog+help@vger.kernel.org>
List-Subscribe: <mailto:linux-watchdog+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-watchdog+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-watchdog+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261112031629.396819-1-mrungta@google.com> <20261112031629.396819-2-mrungta@google.com>
 <87a4mbfimr.ffs@fw13>
In-Reply-To: <87a4mbfimr.ffs@fw13>
From: Mayank Rungta <mrungta@google.com>
Date: Fri, 11 Dec 2026 17:07:49 -0800
X-Gm-Features: Aa3M54qQumEdfjr-IEsPDEOx2Cw2s4PlMggrI6uNDtRGpPaqrHDQs3a1e9WF1YI
Message-ID: <CABz7rdBiwZgSObSG_PWfm37aNoU6KzJeKswGvtC0pEgGJf4Usw@mail.gmail.com>
Subject: Re: [PATCH v4 1/7] genirq: Synchronize in-flight handlers during NMI teardown
To: Thomas Gleixner <tglx@kernel.org>
Cc: Wim Van Sebroeck <wim@linux-watchdog.org>, Guenter Roeck <linux@roeck-us.net>, 
	Radu Rendec <radu@rendec.net>, Marc Zyngier <maz@kernel.org>, 
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, linux-watchdog@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
	"Kirill A . Shutemov" <kas@kernel.org>, Douglas Anderson <dianders@chromium.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 4:27=E2=80=AFPM Thomas Gleixner <tglx@kernel.org> w=
rote:
>
> On Wed, Nov 11 2026 at 19:16, Mayank Rungta wrote:
> > diff --git a/kernel/irq/chip.c b/kernel/irq/chip.c
> > index de754db414d1..565cb0233fff 100644
> > --- a/kernel/irq/chip.c
> > +++ b/kernel/irq/chip.c
> > @@ -364,13 +364,19 @@ static void __irq_disable(struct irq_desc *desc, =
bool mask)
> >               if (mask)
> >                       mask_irq(desc);
> >       } else {
> > -             irq_state_set_disabled(desc);
> >               if (desc->irq_data.chip->irq_disable) {
> >                       desc->irq_data.chip->irq_disable(&desc->irq_data)=
;
> >                       irq_state_set_masked(desc);
> >               } else if (mask) {
> >                       mask_irq(desc);
> >               }
> > +             /*
> > +              * Mask in hardware before setting IRQD_IRQ_DISABLED so a
> > +              * lockless NMI firing before hardware masking completes =
does
> > +              * not observe IRQD_IRQ_DISABLED, skip its handler, and E=
OI an
> > +              * unmasked level-triggered line into an infinite NMI sto=
rm.
> > +              */
> > +             irq_state_set_disabled(desc);
> >       }
> >  }
>
> If at all this want's to be split out. This patch is doing way too much
> things at once.
>
> The current code is correct because it's fully serialized, but it's
> arguable that the state should be set after the masking even without NMI
> in mind.
>
> Though this abuse of non-NMI safe state is just wrong. See below.
>
> > @@ -792,21 +798,32 @@ EXPORT_SYMBOL_GPL(handle_fasteoi_irq);
> >  void handle_fasteoi_nmi(struct irq_desc *desc)
> >  {
> >       struct irq_chip *chip =3D irq_desc_get_chip(desc);
> > -     struct irqaction *action =3D desc->action;
> >       unsigned int irq =3D irq_desc_get_irq(desc);
> > +     struct irqaction *action;
> >       irqreturn_t res;
> >
> > -     __kstat_incr_irqs_this_cpu(desc);
> > +     atomic_inc(&desc->nmi_active);
> > +     /* Ensure nmi_active is visible before reading action or disabled=
 state */
> > +     smp_mb__after_atomic();
>
> Seriously?
>
> You want to inflict an atomic operation _and_ a full smp barrier into
> the NMI hotpath just to be able to tear down a NMI and thereby
> inflicting the penalty on everyone. And then you use a racy access in
> irqd_disabled() to figure out state, which will be flagged by KCSAN in
> no time.
>
> The point is that the NMI handler has to be as low overhead as possible
> and the overhead in the teardown synchronization path does not matter at
> all.
>
> Though you decided to "design" for an easy synchronization path by
> making the hotpath more expensive, where "design" means "add enough duct
> tape to make it work".
>
> Stop abusing existing infrastructure and create a mechanism which is
> explicitly designed for the NMI use case and avoids all this insanity.
>
> It's not rocket science to come up with something sane.
>
> But before we debate that I want a coherent explanation why removing an
> installed watchdog is useful for a production environment. It's surely
> useful for development and testing, but that does not justify adding
> overhead to everyone just because it's conveniant to you.
>
> If you can't come up with a coherent explanation for that, I'm not going
> to waste time on discussions about a proper design.
>
> Thanks,
>
>         tglx
>

Hi Thomas,

Fair point, putting atomics, full barriers, and an unsynchronized
irqd_irq_disabled() read into handle_fasteoi_nmi() was wrong.

To answer your question directly: there is no production use case for
removing or unbinding an installed SoC hardware watchdog. The only
production requirement is that qcom-wdt can be built as a loadable
module (CONFIG_QCOM_WDT=3Dm) for generic ARM64 / GKI kernels, not that
it be unloadable or unbindable once armed.

If we make qcom-wdt non-removable (builtin_platform_driver() +
suppress_bind_attrs =3D true) and register/enable the NMI with
IRQF_NO_SUSPEND at the end of probe:

- Patches 1 and 3 (handle_fasteoi_nmi() tracking, __synchronize_nmi(),
and disable_nmi()) can be dropped completely, leaving the NMI hotpath
untouched.
- Only request_nmi() and enable_nmi() need to be exported to qcom-wdt
(not free_nmi() or disable_nmi()).

Would that approach be acceptable?

Thanks,
Mayank
