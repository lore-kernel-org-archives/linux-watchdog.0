Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796892937;
	b=Cwcp8AZNJrWezPlbLKH2TeW9E8JTrdeTCIPZbugBtnI7NMWT54esmSxBx6xY3FZHExZv
	 wuK7O2lhqJ2dj9/y1C+ygqxAYqh46IitIaGxmmwS5AZb0FrZ0oFxf0K3jFH1FK1LziwwK
	 eFRFNK3toYgefIV5UriXBgs+MAiUgi45q3thnML0rJ6MZuMgTcLIdq31bFi0Ut9lp7C1C
	 XW74aaAc2Y2zAeo8wUXKJtGg21CtQgnECeLN+PMMV0iVWzY0kw7tWU0Pq7YKa5Xc2nMAZ
	 ykNc4JezlZp0nTWN2DAZt/pib7bubOzkuqXbdBQ11oTHEY6zs/5BEoRZ8fC2N0beGVQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796892937;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=zFVorOji8RLB6rNBHYWUvZADN59ceO8CDwUyickXtzo=;
	b=UgQFLfIulZ2JxgpUAXbsMePxhsDxxP+JUCl5H7eiegKs7FzM0rTs7IUGOyJAcziVXdlN
	 dMuNyzmVnu7ZUiGrIQoYX9vNKInXfcJElmf9aMNBNN4prUc9NYIVMP0fr05ECE8FMCNHF
	 heREeX4ZIvtgNGtZ7jc0T8kT0YNkj7mysbmd9zgZ5NS70XqkigTDvvAVLoGC++a0J+tBh
	 ISAWFSgZ2lrpq/BYOGuBB7Q2N8rTKi398ABNFMbxgZOYagSPvlSd7NQDuJvTCAOHVHlHX
	 YvSOzLkpgJl6XCYKORR2S0mJ1KMEZKBikiLf6MjnPVyzxgKwN8wCV6YXN11ovH4tprA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=thingy.jp;
	spf=pass smtp.mailfrom=0x0f.com;
	dkim=pass header.d=thingy.jp header.i=@thingy.jp header.a=rsa-sha256 header.s=google header.b=UqJsm441;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BDCF606A334
	for <linux-watchdog@vger.kernel.org>; Thu, 10 Dec 2026 08:55:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9BDCF606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=thingy.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=0x0f.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=thingy.jp header.i=@thingy.jp header.a=rsa-sha256 header.s=google header.b=UqJsm441
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so701047c88.1
        for <linux-watchdog@vger.kernel.org>; Thu, 10 Dec 2026 00:55:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796892936; cv=none;
        d=google.com; s=arc-20260327;
        b=QvhGo7jfUKfxQP+00Jfen3f0Z5TDJuOUfCSZl05UDG+jbjANX1Ln3D6v25z+YtzZmz
         gCbX0QzWnrOGd1IOuf4jUGJPx19cDzpoj7DWxJfIy/I+Y4pAZKnmpRMvFabyP2JXgssL
         z45QRUWP/ZDIHR0B4M0eL7etX+PpB9Pt3kjUtuhrzNL1zS9zs/iTRyaUVZ0rS909nk/z
         yLLCSFLXua8kcMmlnDQoqfdClTP0qRjSMJ58KcI22gwPAAG+Paa7qEE48BCpfNmlIfDb
         3TAjfcyZ8o2IwIOK98e287lfHiCY8vCXC8AW9Vt8QziVU81ToblrrgCh043z2Uy7TSiI
         n1nw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=zFVorOji8RLB6rNBHYWUvZADN59ceO8CDwUyickXtzo=;
        fh=eLJydImFCa00ZpHhdvh3UEXnVPymXkotpTq8bG/tTXE=;
        b=AENBmtVPaopkQ7SHLkSmCAmv6r4ayWhHz4HeCdtFOnFzA/YgNeQirm+mHuKKNtnySt
         SBATV5JrBvtl2fwnPNPP9M4tQDYUoihUB0HyZS6AnoQWi5IbLVdqxIMP2S0Yq1LYNilY
         5JVuRu9gIzKEYHSf+FKdBV5eDwdoTaw1GVNzr+u6pk8KgTfhanix1x87TjGfc7HYTKK8
         F+VdRO6/zJvpOzrTtJ5wFoFARVOCSLrGhg+beUM36bVkFb0vDNX455TWRfVVIVOLXZ3c
         6HyAd7qoJudvn2GZb3HCfJpfewKbPGafAPx916bByfunlnlAq+a2J/EBrA0s7+axibTr
         Q/2g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=thingy.jp; s=google; t=1796892936; x=1797497736; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zFVorOji8RLB6rNBHYWUvZADN59ceO8CDwUyickXtzo=;
        b=UqJsm441QoY0PrF3CCJveffsCPAsgNITIIQ7/pT+FSAPMY1C7j9NwnYC7nUtjUHl7m
         zeojPc4xT7bY2HifiJaD71yn8SfUQbfYL4S+8Ijv7wMpWgdD9Byanq/mDeOaaFwSCCoF
         ZAJNRp9Kg/evH9F7KnvMgPXt2pyMa3TbGWjJE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796892936; x=1797497736;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=zFVorOji8RLB6rNBHYWUvZADN59ceO8CDwUyickXtzo=;
        b=KDNf939IqLCyJiUkM66vyxULzepTt3y6UyyLTBbM6sra8g1XzGTp+LImLwu0flFlMO
         o57lAntclrwtGWykAFMLYIKVK4eI589gQ5VjFpeJf97d89Be3mgd8ESgHkEn3Wq6/AKh
         oDDzfhG+ycj+bpPZxC7uNRsU6JWn1LaheZg4PGCQvN40OV+EurETmpI8dM88WuScXF56
         bMSIpZFDrxNAvNVq4Ye4VqUrWgyJbYAGBYBgOBbXXHT7fzJmnGWRnBQinRc6+hW/jcUZ
         Lzz6xxUoyLMA4t3LKhizn9Bn1ltLwPbEnNRHrVN5q2UfgKCjG4zhTcgb/zlY6GcBKZqT
         OTfg==
X-Forwarded-Encrypted: i=1; AL+hErF7NsUPDBUrQTAlTKEK/fvUwK9nedjeZPs2h0VkFoeu0bGLcLrWwNDaZO5aaqH9Lq/8Ttl3QBfvbdtNRcurOg==@vger.kernel.org
X-Gm-Message-State: APuU4Z/czXDZGTMu3Q6aH47KRuAbo3niID8NXEQRSadpiDLhRweBbjkh
	q/BXzGPrGEvGTgmMf+6ArNsvwzwAE0DN5UXXFGyqqmkosbdap6dWEqbiRPRDdYrra1SbjMsnvjl
	+opg9KawJJzjR6AIHO+e5VeB8BYuKt8B55QK6M/ROTXDPyzj62pzxzj+mSw==
X-Gm-Gg: AZFdTZd6VNXE+5Al7PH5LtdBjitTwPGDd1R9Buft+BVNtBFxoDisVfU0+14A3TaPX4j
	l3BZyJ3bMaGFPxiy3NIpXuJoF7Cq7rJ82fLmBogOx9PmhrJKNpQ+voZ+oXvFkKeO00ksX76A/ym
	00KsKWI/Yod+aTW87BhTogxNoPoH0Yc+8H+1+/DiY7aNT7MSjUkseQmTcFdUdd7WQ0I8dwhu2NZ
	cIXyz9d96Af8Gc+uMam15GArSXiRDYCJdV+OkaDYHmNW23k613DoeHtYbOHpi2ZMAZxEt3b1nEe
	WE8vxv6jq4xmuyEK6EHFWeEVKglK4YkguYNp8MeYonH94V1QxQXCNbHGBAkrjpgYwEDuSuUdfS/
	q2wGUOMuKBSFDqct00S6ESuU5zYPu92pawdVR/ukd71Tdbe2HLz7gGKFBjbY=
X-Received: by 2002:a05:701b:2815:b0:1b5:5fe5:78d1 with SMTP id
 a92af1059eb24-1b5fe8139f3mr4470019c88.11.1796892935717; Thu, 10 Dec 2026
 00:55:35 -0800 (PST)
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
In-Reply-To: <20261210085155.7-3-emfox@debian.org>
From: Daniel Palmer <daniel@thingy.jp>
Date: Thu, 10 Dec 2026 17:55:24 +0900
X-Gm-Features: Aa3M54qMshVGg8XZkrUEsfMDx7NfHCZJuW9o6B8rETvXEc8cJievi-nQPdciHWk
Message-ID: <CAFr9PXn_ofCNYdMWqA731izLX4KmJH7i-yFSiZSxot2qRj_Jcg@mail.gmail.com>
Subject: Re: [PATCH 2/2] watchdog: mstar: add the M7642 watchdog
To: Emfox Zhou <emfox@debian.org>
Cc: Wim Van Sebroeck <wim@linux-watchdog.org>, Guenter Roeck <linux@roeck-us.net>, 
	Romain Perier <romain.perier@gmail.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, linux-watchdog@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Emfox,

On Thu, 10 Dec 2026 at 17:52, Emfox Zhou <emfox@debian.org> wrote:
> + *     0x00    byte, write 1 to load the counter
> + *     0x10    u16, timeout in ticks, low half
> + *     0x14    u16, timeout in ticks, high half

Looks a lot like:

drivers/watchdog/msc313e_wdt.c
The stuff we did manage to get mainlined so far is called msc313e
because that's the chip I was working on.

Thanks,

Daniel
