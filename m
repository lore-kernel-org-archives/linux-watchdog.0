Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797060903;
	b=2430DhYT4M29PM8u7L66y5ZYIlARTWa4XjhmESaNNSM9qZBAL/24aiPAkdbBPGTrS6c9
	 R9Dc91RZEMPd42kM90lI5FjNLPQ6lgIQJos/jxpbgkU51k1Vgy1Zib1LqlaSgfwAzHBXs
	 IhzthM+Gv5L1m6edu02CRNkbS40l9ULh4i3eu3ylWE4YgSjWr5xCIXjDtNiNxNtB5pSaw
	 2MTBkKwQkeJ3b/5ERW5IrahtCPnvdp3GEA0J0mk0JQVfxTPa5fww+sbibsTe+LfxQJmXo
	 rgzaLtHsrEdmhEcrz1n1o1A8DTTTQ6t3EX7S+6xSTCYouk72VrwT7hB+2264FttvPEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797060903;
	h=Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=XWK2WTiUPk+iqg/6koP+D+/zj3rCe4QOMzyIBQPNta0=;
	b=TDGDTRaI1/cKvnTsbtDDv6qKCrZ/zfjWnnYiDH0Gh8luPCumoLSr0pWrkyzdu29RXcjH
	 isYLSBGDvAr/6xDMp4KtqmEdeY3UaIQqE9u9BufGuMvDQTy5bBjH7DZWUyDzUCbGAmbyl
	 iffcGJBwygyOJZ4PhKnmg1jjXhZ2x+XYVD6pcorKwvjDakkmJPt22Nu4BG4Dw5gd0DdFa
	 fdogiABd0M6H0B+wpPJ8whxX0BjxBQHeY20hBXNKA/khwqnQUu5BA/0PaNUY2Ks9E8Gzf
	 9kAcY7vJmf5TCttfeihzZlzCcRDOy4A0Ta2MQW9+5L/QkE+TSiXbHY8gzCzzrWeRnMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B1iFLz1O;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13B67606A31D;
	Sat, 12 Dec 2026 07:35:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B1iFLz1O
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 428A21F01562;
	Sat, 12 Dec 2026 07:35:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797060902;
	bh=XWK2WTiUPk+iqg/6koP+D+/zj3rCe4QOMzyIBQPNta0=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=B1iFLz1OYMWsPG1RWljuujwzNBwwqU0+ndC65brwZ9pos/skv3j9J3SqWgTdlbplO
	 OFj7CFn2cEbj5EYZZngw5GL6QsudRGyGZVLUmEhnfX5tLAuR7yEf412miE3bEEG0qA
	 oriBAaaAkwzOn4+DatjFQ3En3GEs0HS9y6eZ49fejrzleZ6MEzNiY87FZtHmf9PmgY
	 maAUJpXpl64tcg4itj/sQEZEm2SLk/J0xI1952J3qhq59KjjI0IOMHxY/hR2/tTz+T
	 Kwkj45zf6gBIhtVg6CSC6vWNZP+6ove5x8MqafsG45HCVuralD4ZomXCGF+ssUuE+I
	 Rak/8zDUFsSrA==
From: Thomas Gleixner <tglx@kernel.org>
To: Mayank Rungta <mrungta@google.com>
Cc: Wim Van Sebroeck <wim@linux-watchdog.org>, Guenter Roeck
 <linux@roeck-us.net>, Radu Rendec <radu@rendec.net>, Marc Zyngier
 <maz@kernel.org>, Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
 linux-watchdog@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-msm@vger.kernel.org, "Kirill A . Shutemov" <kas@kernel.org>,
 Douglas Anderson <dianders@chromium.org>
Subject: Re: [PATCH v4 1/7] genirq: Synchronize in-flight handlers during
 NMI teardown
In-Reply-To: <CABz7rdBiwZgSObSG_PWfm37aNoU6KzJeKswGvtC0pEgGJf4Usw@mail.gmail.com>
References: <20261112031629.396819-1-mrungta@google.com>
 <20261112031629.396819-2-mrungta@google.com> <87a4mbfimr.ffs@fw13>
 <CABz7rdBiwZgSObSG_PWfm37aNoU6KzJeKswGvtC0pEgGJf4Usw@mail.gmail.com>
Date: Sat, 12 Dec 2026 08:34:59 +0100
Message-ID: <874icjeyu4.ffs@fw13>
X-Mailing-List: linux-watchdog@vger.kernel.org
List-Id: <linux-watchdog.vger.kernel.org>
List-Post: <mailto:linux-watchdog@vger.kernel.org>
List-Help: <mailto:linux-watchdog+help@vger.kernel.org>
List-Subscribe: <mailto:linux-watchdog+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-watchdog+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-watchdog+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11 2026 at 17:07, Mayank Rungta wrote:
> On Fri, Dec 11, 2026 at 4:27=E2=80=AFPM Thomas Gleixner <tglx@kernel.org>=
 wrote:
>> If you can't come up with a coherent explanation for that, I'm not going
>> to waste time on discussions about a proper design.
>
> Fair point, putting atomics, full barriers, and an unsynchronized
> irqd_irq_disabled() read into handle_fasteoi_nmi() was wrong.
>
> To answer your question directly: there is no production use case for
> removing or unbinding an installed SoC hardware watchdog. The only
> production requirement is that qcom-wdt can be built as a loadable
> module (CONFIG_QCOM_WDT=3Dm) for generic ARM64 / GKI kernels, not that
> it be unloadable or unbindable once armed.

That makes sense :)

> If we make qcom-wdt non-removable (builtin_platform_driver() +
> suppress_bind_attrs =3D true) and register/enable the NMI with
> IRQF_NO_SUSPEND at the end of probe:
>
> - Patches 1 and 3 (handle_fasteoi_nmi() tracking, __synchronize_nmi(),
> and disable_nmi()) can be dropped completely, leaving the NMI hotpath
> untouched.
> - Only request_nmi() and enable_nmi() need to be exported to qcom-wdt
> (not free_nmi() or disable_nmi()).
>
> Would that approach be acceptable?

No objections from my side.

Thanks,

        tglx
