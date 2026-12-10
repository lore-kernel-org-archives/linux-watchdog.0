Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=74.125.82.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796898072;
	b=QubUhF2A1NKaJsFSxN/PudKGLIzFx47aB3JVKZzx41KoiyQIbfbn5daGq4ER+/CXMirj
	 7AsglZNIDsEv0hVnB37ihvMc/pmP7SBPxGBsqBv3BovqfJYXlkQhX8dWatgUvmgEZDIZj
	 UWVLStESaUhySnu1Wta8TGjTPZn2y+8GPgPE1MoycbrVLP2XJQdsW4eadldIW3I2o77SP
	 ALWP4c1VsreoNmRuX7Z6YCZv6ubFXdPASlaBnGm3XWJA8VDnOpC5kAeOm2e0S7ITjnPQa
	 kjGi/DezvdDiBxLH0E2Jo8p8wxwo4/FqgPhB4KZqAeevrP4ki4uV96dpRstZRo+kryw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796898072;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=7u/XVRrgkFg2gedR0QnrVR0j80Hi5zz/8BnwwaGQOfw=;
	b=q0G0rwKODslK/z3kKzNjNnIdTYwI9xkBvmKHWtRGo9oMNzSXBYCvjHJG20eXVcIdyF/9
	 uJJ//ON6YYOx8TTNE4f3LSUIReDr6RX+qnjXwNA4VvCHrmkKJC7CcnMy2QMGjUz5BnvS4
	 +vzxccBHLqnCOlSHYi0sik28qy2odKaA60MvGPaO1t8E4S6ADqVjoxrE+R7Wcrvh3AzKj
	 DTUVt17OGPEY5dJJ+pugKtZCfLK74R6VUB8MHyh06NVPOW/LkSq4t4MZBYImJL2dWtWo1
	 wICcbbSphlnp+n0VFeeZm46m3kOLCHvsjugiWzw1Qrc4vOwV0IS6RwixaaYatLX3R3A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=thingy.jp;
	spf=pass smtp.mailfrom=0x0f.com;
	dkim=pass header.d=thingy.jp header.i=@thingy.jp header.a=rsa-sha256 header.s=google header.b=jjyf8Ks+;
	arc=fail smtp.remote-ip=74.125.82.43
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB26C606A327
	for <linux-watchdog@vger.kernel.org>; Thu, 10 Dec 2026 10:21:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB26C606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=thingy.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=0x0f.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=thingy.jp header.i=@thingy.jp header.a=rsa-sha256 header.s=google header.b=jjyf8Ks+
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-1b5ffcf160dso468723c88.1
        for <linux-watchdog@vger.kernel.org>; Thu, 10 Dec 2026 02:21:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796898071; cv=none;
        d=google.com; s=arc-20260327;
        b=UxOhmJyjEEQU4OmJOzDJTf2RuvbXwSYPt8nVNpCEstw2cP58gs6B82i9wCF50AyiqS
         tUpcvt5mmI0RoY9Uq3h2jek38enUWYmqnytuBpfjpZYxDGgXlyGVbpA+rptLdX4bN1sA
         Vp/yc6jLljMvBVkdK2/y242u2dWS4kCRvSt8DNGY253jWqVEbSkD47uQP/Cyuvn40QWG
         hU6GLn6a16j/R8haKO0Wwqs0rKS0MghacnSsEqx1B5CcqS9K2LXdL/vNrsKNh4LXBEY2
         5ekVp1btIstpgGhg68avQsWp9Hb3apgGWy0iPVTWfN9ntNroZHTM1xw9oJwLom0WdGDQ
         BPnw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=7u/XVRrgkFg2gedR0QnrVR0j80Hi5zz/8BnwwaGQOfw=;
        fh=zVkFC/VQtmhQLzdHg4X5WxHDgly0Tgpia6Lp4dk5sMw=;
        b=dzVOg/FapG/1EywudVWOai34+kH8ucREu0GPtFU/9AU2ousRt0MO7I1PCy6pm076Bv
         JKYAxJoG0Jdo+T56omZIUuaIsv2JcKmSYfcKlhGl1uGuo/EdMQadevaTB2XUuj96oqF+
         Cz6B+f58i31rhx/Gs4gUOINERpEUe437WFWbuNwQ/gsq72Hyek1HKE+JsB0fL9RSLp0u
         urpf9cbFQyQtP/4OWgz5x63UEPeMNZ9wu3mYBlwCdHXFsL2Ktej046ggwxJUetHSG9dK
         EJCMtuTUaSgzW9KvgUWDycYbqY7LEg+VYUWdt7GYsM7JlpZoUN6F6xaNdpiCFuONozuF
         05HQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=thingy.jp; s=google; t=1796898071; x=1797502871; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7u/XVRrgkFg2gedR0QnrVR0j80Hi5zz/8BnwwaGQOfw=;
        b=jjyf8Ks+VwnjXOTNGK97PghL6d1PZgl5tHXdSP7gvg9l+WYMLEqPRDDBDBsf9km6VM
         eMCxS7dJgA/X8ZxnXeaKp3W41qTPNjeLNI/zPRVO1G215vHY/p8MIJsf9JvNpkG2zW7S
         iEwGy4uRN5QOJl9fu0ReauQJ5NaU6jWsDhIOk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796898071; x=1797502871;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=7u/XVRrgkFg2gedR0QnrVR0j80Hi5zz/8BnwwaGQOfw=;
        b=Ur3o3nS4ZKEJcVQw8Fcat2/UG78DRNpYob3oIulZLu/2ZpgRPy+MeggGxl7EMoSQhZ
         6fl13ztkt/hKCO2u8RQL7vDm+A47dKHLwXi2UH5PKS8ICU5MTL5QnNN2OYX920yFd9dq
         WPwMeWj6OVoL3J3m1eQzA4WmIr37yWLi0NyrC79zzhdgz5q/BJeDvFWub9/fhAe/5aG3
         18NxNFvgQBtPNafksHax9bpikPb22K2FHT2JUm9MG1iK7AVKSuzcS7KWRuVV4fkR5BRw
         PuZ/qc4Jyy/dWogezNbvKOgg6akR87xwC+OYmIjj1oo0LIH6gpMX3IwAKYLzpKwO7zzZ
         cI0Q==
X-Forwarded-Encrypted: i=1; AL+hErHmo7c4kBCAF4w2VSvSdMCAXjmQSOzdL9yo6MZjwN43BKuKDol9U7Q7KI+2oXcMh9lhlgeJhCIuH3IPI32RDA==@vger.kernel.org
X-Gm-Message-State: APuU4Z/lpgC0FO08Pihels7IXOw8uG3hDu9BqXjeTkKE1xdFBFrlSk14
	2TtlNPWGc7sx/bdfgRKFL7d3BxiIySbzwbnzY37uEGSRu6qz2SOO7UilvvhgfAszHcsAsPt1+ch
	K3S3m36DB1rGNUdzKLaVQP3fIiE38Up3UlON/fNPifA==
X-Gm-Gg: AZFdTZd4vhkkdFQNgDrlh8TILrK8gUjK8NiVrFH2uOCM2oGJgiQ+83JKcBIxIizJl1o
	XPjFeV2WoaquVyYNyFzoLlzBMKGkVhr5CJSUOKzgX6kR7r7B9qvsnheOdjTsKE/81kTUL0ixJHC
	WolUXgv8cYZci98YQFEhS6p9jvZGKGPOwl88ybagxNGblaX+N7oqOGGGaFzTLwT18BH7NMATprI
	suL0Gm61T2oTE2yIadNeTlZSuDRycmYn0r4CJPMRiZENLa+69/yKMaKXpoii5k26IjjtCInKo8U
	eflpPmM0qfZgCKh7SSahmuVeoQhi3Rv0k/pZ7mc4MQahX2Dt5MBy1nT3j8LHklNYPX7sBMqEZt4
	xfh1SYfpwEkoEezuUqCNyHFLo0i9IzeKmvPcOhQ==
X-Received: by 2002:a05:7022:1309:b0:1b5:2988:eba7 with SMTP id
 a92af1059eb24-1b5fe895817mr4427789c88.41.1796898070762; Thu, 10 Dec 2026
 02:21:10 -0800 (PST)
X-Mailing-List: linux-watchdog@vger.kernel.org
List-Id: <linux-watchdog.vger.kernel.org>
List-Post: <mailto:linux-watchdog@vger.kernel.org>
List-Help: <mailto:linux-watchdog+help@vger.kernel.org>
List-Subscribe: <mailto:linux-watchdog+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-watchdog+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-watchdog+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210085155.7-1-emfox@debian.org> <20261210085155.7-3-emfox@debian.org>
 <CAFr9PXn_ofCNYdMWqA731izLX4KmJH7i-yFSiZSxot2qRj_Jcg@mail.gmail.com> <0ba9bac6e03da2006cec7bc55a10f510@debian.org>
In-Reply-To: <0ba9bac6e03da2006cec7bc55a10f510@debian.org>
From: Daniel Palmer <daniel@thingy.jp>
Date: Thu, 10 Dec 2026 19:20:58 +0900
X-Gm-Features: Aa3M54oygJN5X1EpADft9yb1bEHgF3URkEOLXxdu7H_fWH8pURnnHem7rbTcsBo
Message-ID: <CAFr9PXnyeZ5fb_jjP--6XTSK7ut6M3D5KWjMUSAcqb22sQ8aEg@mail.gmail.com>
Subject: Re: [PATCH 2/2] watchdog: mstar: add the M7642 watchdog
To: emfox@debian.org
Cc: Wim Van Sebroeck <wim@linux-watchdog.org>, Guenter Roeck <linux@roeck-us.net>, 
	Romain Perier <romain.perier@gmail.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, linux-watchdog@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Emfox,

On Thu, 10 Dec 2026 at 18:16, <emfox@debian.org> wrote:
>So it is the same watchdog rather than a second one.

I have a feeling you'll have a few things that are the same in the
same block as the uart, wdt etc.
It seems like they took the same template for that block of "low speed
peripherals" and copy and pasted into multiple generations.
The weird register spacing seems to be because it originally comes
from an 8051 design. You might even have an 8051 in there :).

Cheers,

Daniel
