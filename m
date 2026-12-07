Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796646522;
	b=kyx336xIF8/SASfir2TpQZHW5kDvkFvE69ozKhWiQJqrTOUj7Kp6HNQbHiZp5YQa8JKQ
	 uqqoWOPe3rAhvwudWK0QdEFaeuKrpYBpC6NsbxMqCICPMRQPb/yOsJQDZ/14jjvwkG213
	 mbiHsFSx+gLQYQpIL2kPc9Gd4thGu1bQSh2l+k9M9+ukgIpFSC0hXWfA0l5Gqm3T5UTFh
	 WrYTNj6016Bo7pvBxValCjCArslz6EcZtoq0wm0GrB15rPiO84Xle5qrvbRBNEf5MX0ll
	 2vcrjaBm7LLepyAcINGTsTbc0kMSmf1kJOGrs9QWmKPv++hrNsHuPNojoANNW4cbETw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796646522;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:Date:Message-ID:References;
	bh=Hb/7kHuQyx1+0hbWpnHolvWWvNankA+S6wp+kLPlKT4=;
	b=JhpUmp950SnCVtH4QekjxOQENuRmGco/wpo3yFhko18ILzvN30A+1qfFvM4eG/Cd1RTN
	 DeCz6yM24jneDawhnNRkFFn8grq9kg7+rP6V19IerySYK88zKTg1K4VciQaP/eGHgDnSV
	 2muiJ290+SxP87mJ3S+Qfj17yTpqgMz4Yx8plkBSyv+QcgmWiF5/hcDsIk9FJkgYAqSlB
	 6IrT7nhbwl56gn/mGon9Md7cTtEfH4f3x3KkR20dtwMKJeXGPP4YQi0OkZUN/EHvzAasz
	 QrE3ekv5TBj90XdNSKgu6o5r7byYLuuAZTmco62wXJLnX+7zFrOq5cCJ5HTTTaIomNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="u/YgKX9B";
	arc=none smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D347F606A33D
	for <linux-watchdog@vger.kernel.org>; Mon,  7 Dec 2026 12:28:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D347F606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u/YgKX9B
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-1b5d5fdefe2so3559440c88.1
        for <linux-watchdog@vger.kernel.org>; Mon, 07 Dec 2026 04:28:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796646520; x=1797251320; darn=vger.kernel.org;
        h=references:message-id:date:in-reply-to:subject:cc:to:from:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=Hb/7kHuQyx1+0hbWpnHolvWWvNankA+S6wp+kLPlKT4=;
        b=u/YgKX9BsPlO1/B8LN+++Nm1ikfFj7oAxp7jNCDAR+8x4nKkGJPOr5aKwnDsGIFzuw
         dTTAQHQHVysZrbRoxD6VXGjheQM3HIj4U39p4HIb0XgmV0q86t7nZEyisWWQ42EWchl/
         ndBFFiPjZlsHVYpok4SHeKzXb+dqWzneR3YC3VD33po5hWC1r7EtVCt2dRNbLKB5dBVz
         GnaJ/1MTtjzx35IXXxxJfKMb2pbOeXcf6wxq0vVGP6SmxPpj5C4TCDIbghomI7eEVPnK
         RhHUPhGMkEVwgCXW2zvMingWXAaZTxYNr+T+UbU4lSS0vfyX+zJ15nt754YRf4FL5n57
         Z6sw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796646520; x=1797251320;
        h=references:message-id:date:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Hb/7kHuQyx1+0hbWpnHolvWWvNankA+S6wp+kLPlKT4=;
        b=IPzHEqcS7ydSWGwA8+jXj96WcSWegxwdXomCxPTO4/2NEclNOtvujWngv+wwguGAxW
         xb6PuSAYSvwDgVaZGoyk6lo74dMQErV8c8o6DiX8oSJ++62sL95gW5qQ5eWcUPK50xek
         EHvTDImQp26TSlvewcTwzXtgKpbMXgy0mqbISQnEUYF3wG/OyW8uiwrIuELHbpEwIejV
         k9LCbTkiXJf530yB4VBgT52AfR9Q2k6lQO+tEpd1TmTbwnW26yIIg93kaBcTwdH8jhNv
         EVkVwRd6n+r5M670R4NAmN+jOtrRMK6MDrsu1Do/AI8d7JJhqN+hRjLkKZRythGLlTSl
         Qozg==
X-Forwarded-Encrypted: i=1; AL+hErGJBtwb5i/EBySzz3Rqe9VZBxoUEUZtRm8amXQUXPFQ1EYgcAsgvgvWCEXiYvFmJwFKnhGznNQ3T5YGwKe85Q==@vger.kernel.org
X-Gm-Message-State: APuU4Z8bZqWB6m1q9OejRtObXuv2CM6v/b0rtvL7TJX7M2yqAqADyl9M
	ALQhRnRf0TizibGPceuZUeVxWQPlOLtqp9jzklOia/zezbifbJUgXMYLgpK/PkEY
X-Gm-Gg: AZFdTZdjdyodedE3oaZ4fr+LekgNDNghHWFBRmILKPFlaLktkcnbGOuSdwb4EzC+VWj
	KXwuyKTBsxwAbBIJ3JfEsEbGPegy8Hei3zVlzfh6jZUsim4npzSlTQWhDWdsbSwRAc5pED0ILBx
	eArFlH9viDGtGOHHJbRrMZkAzWJi8+XwNr60nH16AlvVtNZ4RSp2NoKVA8oCYDK0jBWxydc2mse
	BiJpC4tbIlHN5RTOxxWHQzQrLMFySckKM66lYK/k3aQUaK4mkCnxert8cS3sHalX+4NwtyZHQZO
	jniym5xndcIvUI3hHXvE5o/B2ytDH+JcYvPOTS1+2aWTpKorbsJag8UxGl4KDuhISDMgWcnXTBw
	R1SjDIr2i99As8hqLCepsPz7+Wj6VefV7mUW7Wm20uY9ao/LoJdtRIz0rYvRDFKHDqllLUYMmY8
	JADk0Wtck0HxwwGO+3tSC1mmUxRdflpXxxfDw3UKAxudHEb2cxBoHqQAxWvIwnSyb7wRXOTvTzL
	WpBJ8MN/BlTlF4eBTbI7c2+3zHsko3exjMn0/b9s0DrWZSfSF2KuSqioboV7KAu6cN+F0gklI7U
	tyeR2Pn8ZPC5wv/SCxi28H9TlAQ=
X-Received: by 2002:a05:7022:1113:b0:15a:4155:3d9d with SMTP id a92af1059eb24-1b5d71202b6mr9852825c88.31.1796646519668;
        Mon, 07 Dec 2026 04:28:39 -0800 (PST)
Received: from pve-server ([49.205.216.49])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d644109esm39014313c88.8.2026.12.07.04.28.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 04:28:38 -0800 (PST)
From: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
To: Pengpeng Hou <hppiscas@163.com>, Madhavan Srinivasan <maddy@linux.ibm.com>
Cc: Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>, "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, Shrikanth Hegde <sshegde@linux.ibm.com>, linuxppc-dev@lists.ozlabs.org, kvm@vger.kernel.org, Pengpeng Hou <hppiscas@163.com>, Wim Van Sebroeck <wim@linux-watchdog.org>, Guenter Roeck <linux@roeck-us.net>, linux-watchdog@vger.kernel.org
Subject: Re: [PATCH] powerpc/booke: use IS_ENABLED(CONFIG_BOOKE_WDT) for WatchdogException
In-Reply-To: <179635170533.74470.14039483594135636314@163.com>
Date: Mon, 07 Dec 2026 17:56:23 +0530
Message-ID: <y0a1uvio.ritesh.list@gmail.com>
References: <179635170533.74470.14039483594135636314@163.com>
X-Mailing-List: linux-watchdog@vger.kernel.org
List-Id: <linux-watchdog.vger.kernel.org>
List-Post: <mailto:linux-watchdog@vger.kernel.org>
List-Help: <mailto:linux-watchdog+help@vger.kernel.org>
List-Subscribe: <mailto:linux-watchdog+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-watchdog+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-watchdog+owner@vger.kernel.org>
Precedence: list

Pengpeng Hou <hppiscas@163.com> writes:

> A modular Book E watchdog driver can enable watchdog interrupts, but the
> exception vectors and kernel handler currently depend on the built-in
> spelling of the driver option.
>
> Include the matching exception handling for module configurations too.
> Keep the vector, C handler and KVM dispatch guards consistent.
>

Agreed with the reasoning.


> The issue was found by our static-analysis tool and manually reviewed.
>
> Fixes: 609af38f8fc0 ("powerpc/booke64: Critical and machine check exception support")
> Fixes: 6328e593c3df ("booke/bookehv: Add host crit-watchdog exception support")
> Signed-off-by: Pengpeng Hou <hppiscas@163.com>
> ---
> The patch was prepared with Gemini and revised with Codex assistance
> (Assisted-by: gpt 5).
>
> Built the PowerPC watchdog exception paths with Clang 18.1.3 and
> BOOKE_WDT=m. On 44x, traps.o and head_44x.o gained WatchdogException; on
> 85xx the change was visible in traps.o, kvm/booke.o and the preprocessed
> head_85xx.s; on 64e it was visible in traps.o and exceptions-64e.o. It
> was absent in those checks before the patch. No watchdog interrupt was
> triggered.
>
>  arch/powerpc/kernel/exceptions-64e.S | 2 +-
>  arch/powerpc/kernel/head_44x.S       | 2 +-
>  arch/powerpc/kernel/head_85xx.S      | 2 +-
>  arch/powerpc/kernel/traps.c          | 2 +-
>  arch/powerpc/kvm/booke.c             | 2 +-
>  5 files changed, 5 insertions(+), 5 deletions(-)

The changes LGTM. Yes, it make sense for this go via powerpc tree.

Reviewed-by: Ritesh Harjani (IBM) <ritesh.list@gmail.com>

