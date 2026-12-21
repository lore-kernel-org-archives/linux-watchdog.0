Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797858454;
	b=C036PGNbfGobSUTtSKxkdnhCOfXkj30hAjatb1+tVEYHIm37FQc6ZJffl7a9skBWFzBc
	 1YqOEowzilK9dSS5kh4/aUhLRECY+61OZwQKehnkamsLsShIafKWBK9Fln/4mk4H6eNAK
	 8zQDaMTvUEbYjO8MOX1V9ruUXkH6A1tb5zZKIWi6k/8XqffgJvdSQKYmkBYVI5R3r07+T
	 //w2I8OTW17v50yOyOr2sjZQ5kKcE+hO32iIIr+ys6K7PQpqpINfZWCbGaUekf3JBfNl7
	 rH66dlrjyoqGDVeonGV8+v55l9m3Sk74V14cri6CYO/mRgVgfkk0WBoOPmsa10GfI8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797858454;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=P5y1X61qEaus78H+XV8ksDPiYJbySvM4aP7vaCnDAME=;
	b=GamW9Uoyr2JzAEh0SCAo/FwbcKcpObsxnguhMSwskbs/TEv0BQzqDQYCl9eIIGPl0QAo
	 DtS5TpLgaa2f7tbGNgsZ6Sp9NwfmrbcvGx4ecA32oh8QVaTaCw8+BUMIHm+EAyCHnM2vq
	 n0oVmyVOggKyDh3S/QRNzpo3cEJmYdpQF3OIE/iVoSM81xvG1PRArF6TNpzaZU88CCmBL
	 Frsf9R3XMBmVQaWOPJlNDiNcwdmwXziK0TXYhRh5EWCe195KY5pvqGJcS9X+XBpLgrbF+
	 DdoayYbEKl0jFB68EMbeA6dEDrBjdDsvUdLXzRojJLNZjxbqsBacrRLIJ5xaGldDo1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=OVZOxEw6;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77C08606A31A;
	Mon, 21 Dec 2026 13:07:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77C08606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=OVZOxEw6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1797858450;
	bh=dird9li3MLAARnyPwvLA06lUlN1dZ70gK5VX+fi6fI8=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=OVZOxEw64zVgNj4n2+dlATJXXBGmy8dYvfDd9T2cFmMYQQm3/GIMaHxns+q7M+ka4
	 FipzCCy7XFt3ALG6h837+n1TKpdzz/Vh3VEE5+l+1f+9MiaPyuVRz0qbwkEFf87HdS
	 oLE5O6sfUdC9LIS30LzWjnwdgsJPqD6nmJaXW/slJ6ozQ5vmIpxBCY1NjG3k7xs25K
	 i1KV+3QEdvhFBLPclGtUnpyqEkAbfDrThVWuLaFMlgW4KeFlF8NWofzDKaGdUBVKss
	 DOuEw29T8kIlu9ShFc1DqATHlC45qwhsm3qWi2ENg4hZxs19MRjYSgJPfBTLpfXhwg
	 4LVBkH96MFA3g==
Received: from [100.64.1.21] (unknown [100.64.1.21])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: kholk11)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 88B0417E0E33;
	Mon, 21 Dec 2026 14:07:29 +0100 (CET)
Message-ID: <fa71e674-ba3b-439e-999c-87681b830968@collabora.com>
Date: Mon, 21 Dec 2026 14:07:29 +0100
X-Mailing-List: linux-watchdog@vger.kernel.org
List-Id: <linux-watchdog.vger.kernel.org>
List-Post: <mailto:linux-watchdog@vger.kernel.org>
List-Help: <mailto:linux-watchdog+help@vger.kernel.org>
List-Subscribe: <mailto:linux-watchdog+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-watchdog+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-watchdog+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/8] arm64: mediatek: initial support for mt6768
To: Roman Vivchar <rva333@protonmail.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Matthias Brugger
 <matthias.bgg@gmail.com>, Sean Wang <sean.wang@mediatek.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Jiri Slaby <jirislaby@kernel.org>, Wim Van Sebroeck
 <wim@linux-watchdog.org>, Guenter Roeck <linux@roeck-us.net>,
 Philipp Zabel <p.zabel@pengutronix.de>,
 Daniel Lezcano <daniel.lezcano@kernel.org>, Thomas Gleixner
 <tglx@kernel.org>, Radu Rendec <radu@rendec.net>,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org,
 linux-serial@vger.kernel.org, linux-watchdog@vger.kernel.org
References: <20261126-6768-init-v1-0-abc364a2447e@protonmail.com>
 <af676d90-23cb-4df4-a02f-0679aedb02ec@collabora.com>
 <cYCBxSlTrFfWzcZbGL7udkazT7XVAFfrM9xsBODQtOCEVYrRZGiiw0JD3xyFZUITQv3HQaYD9E4NjdkUaioJzF6rWm-Rxm47x_pCaaNGcy4=@protonmail.com>
From: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Content-Language: en-US
In-Reply-To: <cYCBxSlTrFfWzcZbGL7udkazT7XVAFfrM9xsBODQtOCEVYrRZGiiw0JD3xyFZUITQv3HQaYD9E4NjdkUaioJzF6rWm-Rxm47x_pCaaNGcy4=@protonmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/21/26 13:24, Roman Vivchar wrote:
> On Monday, December 21st, 2026 at 2:12 PM, AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com> wrote:
> 
>> On 11/26/26 13:39, Roman Vivchar via B4 Relay wrote:
>>> This series adds basic support for the MediaTek mt6768 SoC and Xiaomi
>>> Redmi Note 9 smartphone (codenamed "merlin").
>>>
>>> The mt6768 is a 64-bit SoC featuring six Cortex-A55 and two Cortex-A75
>>> cores, typically paired with LPDDR4X memory and found in low to mid range
>>> phones.
>>>
>>> This series requires custom TF-A and U-Boot forks, because the device
>>> shipped with broken PSCI implementation and bootloader that pollutes dtb.
>>> TF-A: https://github.com/mt6768-mainline/arm-trusted-firmware
>>> U-Boot: https://github.com/mt6768-mainline/u-boot
>>
>> Define broken?
>>
>> Is it as broken as literally all MediaTek SoCs from that era?
> 
> No, mt6768 is a bit better, because we have SMP working. However,
> even on 6.6 vendor TF-A cpuidle would cause RCU stalls, and hotplug
> requires invoking SiP to properly power down the core. DVFSRC init SiP
> call doesn't exist on 4.14 TF-A.
> 
> This said, I would prefer to not rely on stock bootloader. The older
> SoC (and device) the worse firmware it has.
> 
>> There must be a way to get this booted with the stock bootloader... perhaps
>> remove the PSCI support from the DT for now, so that you can upstream it at
>> least with basic serial?
> 
> I really don't want to go with stock bootloader because
> 1. it's not possible to boot without having SCP and chosen nodes
> 2. it needs device-specific dtbo with nonsense which shouldn't exist in
> upstream
> 3. it injects root=/dev/ram after boot image cmdline, so booting from
> eMMC without initramfs is not possible.
> 4. device name gets replaced with generic mediatek,MT6768
> 
I see. That's really the usual brokenness.

I guess that you're *also* upstreaming the TF-A and U-Boot support then to the
respective projects?

Cheers,
Angelo
