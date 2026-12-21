Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797858129;
	b=zyEVOEfoX8lzQvkKTTpKUL++utSKtbPIiNRcadrlfIctPei7Rqt8NVAXHR1aI8ThC43H
	 Dc68lYEOx/kzHBT2vWEV+3u5X/WP6y1Jc3IfPWM0ax8GRwoEYI9dmZotpORwduq+B65Hb
	 aZvgwySOHIAec0QMc7s7IXdziknr8Nx+XEnCdB+kIqu62ebc2HjOm0BIspLO+0nMk9uJp
	 MaMyZw5EUodJFviMLPvfpMBmcxjKOHIYXUOXV7wnDbD0VZXsHiX9eyyQafJ+Gn4YI82+P
	 p4JA0KATUAaJq/R7L1N/rejVdS0q9eLIDBK7ELavr/TOckitRl/RK4rKOAdsuHPA6kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797858129;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=PM0eomboFuWuTD7hTFIsBvQJalD70OK8/a8M563edpg=;
	b=C1GShYMJhF8QGNKeto9LQSJ1pvFRfmyWnJnSsfa/m3wTl/KIUMlpBg/5ixIt04oV7BJq
	 1wiC8NmldZlrPOqUv31VEO9vPn9q9164Amka8GXOyL2wXVvFk9SQolOV0W8UUIZvLRPWT
	 fQ1rmnsmcSkq91Pv9MFO+wEidCFlLJaAI+Qm/I5Dr7rfnJKaUTIgVpQSJh9ZZwA2bYdFc
	 9jvfD94TRverTIGfcMP41m1L7NsYlSyDqSYrw3Gl5B7jb/qLjZhd+aNjk3qB3TT63MZ0Z
	 RtPuwEsHASha0cBuAW6Sip9V/O4SKXN5JLYvksVDoc7g3HYtsywpx27XY2+ODG2xYew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=LZrUWyCd;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27539606A333;
	Mon, 21 Dec 2026 13:02:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27539606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=LZrUWyCd
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1797858127;
	bh=i0Ym/w043z3N8KCARRt6CMUJhbpUUGZybi6BtmUcMVk=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=LZrUWyCdB3lyTCcDMWTQXkA8JWfMAm8uJk5OJAl8ihx3UMd7G2D3vUI+ez2m+MlPr
	 G1offUE4x3JafBM/ryWi4nDGKR2I8uEVqrMVfZJxzeLRnWuMGVcpOSDwrwY9YIH+K4
	 /XQ6N0NBZz+smJKwnLWXWtrWRcicGA3csL7NmT/wdhEJtZVVFW/1iMqYRePYl8BA84
	 FHBxadL4g5G6vkp2IoBDXnNNwsCRqN2JPIO6Pyn0JVnog1Gw6doF0GrrMJtYlnJ8l5
	 S32q7hUuZ9AZLPRZc68pSubxx6z0TFQr/LsUyeZLBEjEYrZ87NGrpxs0f2qybW8knv
	 3rsBb0kZo6j7A==
Received: from [100.64.1.21] (unknown [100.64.1.21])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange x25519)
	(No client certificate requested)
	(Authenticated sender: kholk11)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 081A717E0E33;
	Mon, 21 Dec 2026 14:02:07 +0100 (CET)
Message-ID: <7039ba5e-7021-46a1-8546-5ab207a02fd8@collabora.com>
Date: Mon, 21 Dec 2026 14:02:06 +0100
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
Subject: Re: [PATCH 6/8] watchdog: mediatek: add mt6768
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
 <20261126-6768-init-v1-6-abc364a2447e@protonmail.com>
 <c7fb410c-06b7-434f-8823-ff429f0d080d@collabora.com>
 <NMotS2Ysd0W5xktPFfXfoy-qWZpyv562Xr3y8NJ4K_nSolPFA_Z8t_pXi7_SeYKjo1O-B1m1VIVoORVeXePG4la6nD_Y-zYRXjJMYwuIzmg=@protonmail.com>
From: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Content-Language: en-US
In-Reply-To: <NMotS2Ysd0W5xktPFfXfoy-qWZpyv562Xr3y8NJ4K_nSolPFA_Z8t_pXi7_SeYKjo1O-B1m1VIVoORVeXePG4la6nD_Y-zYRXjJMYwuIzmg=@protonmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/21/26 13:27, Roman Vivchar wrote:
> On Monday, December 21st, 2026 at 2:11 PM, AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com> wrote:
> 
>> On 11/26/26 13:39, Roman Vivchar via B4 Relay wrote:
>>> From: Roman Vivchar <rva333@protonmail.com>
>>>
>>> Add support for mt6768 watchdog, which provides 12 software resets.
>>>
>>> Signed-off-by: Roman Vivchar <rva333@protonmail.com>
>>
>> This commit and the watchdog bindings should go in a separate series.
>> Please split.
> 
> This commit depends on watchdog bindings. It already got applied in
> Guenter's tree, so if v2 is needed I will drop it.
> 
> Best regards,
> Roman


Ah I missed that mail. This is good then - you can ignore my comment :-)
