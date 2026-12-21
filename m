Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797855113;
	b=uIip4QOR8OSTNAgM8OPaqYF0Kp1FJFQ+ouePSHpdHUFBQ5bg2IDsGegxUGQsH6kwvleD
	 FnwmgGP0sd4ySm2MtUB+j4Lwyt2uEmTtorf+X1w9LWgjGzgdewlHfoW1kDu1YHmPZ/7dk
	 5QBZDyP9KJYIoxpYdV6YQQao/kGg83bfGnQMvtL5j49kRvvB/2VPkeOfIGMYgqWQRvvTt
	 wZTQoipfm4f+CWFq6xEfBl6IeA4KXAzHCLCKtYENA2gvHK4xteLseLLA5qhgzFNl5ea80
	 7k4MY5d7021OdgM1wE2B5AJOeyDDeUh3cHVIsQJZszL+G64htR7jdrkgBu/ifS2TIIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797855113;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=ee1Z4ce0hwJPod5m6UPNvVUzpaG3lVQTCTV54ur4J1Y=;
	b=2fIdMCk5kVwosuTJoJv/a0vwi00GcWL1f2Z6huOrmQN1U+8jU4/nlDiLz6DZGcHZsJVG
	 toXqsWpGeJ1aU8Kz2DKANwWd7Augo4m5GvxRf0XFzljGGvIikgdIeAal1nafsTB/7tVEL
	 YlcPFgpsW2EapDG6tchhCoAyFrqUAutMQJGm7O+o8swAh5JxGrawq3I//46L+kMhZd8Am
	 n74KfzbU86ZxqGv9dU4oLlDxemWJn1Cmouy2h1R+dnXJNjXSSXmZjYHQ5hf17WmqtO3Lc
	 Dvvt2XfArbBGmk/uRTPlsDkdeuFy0uypaIU1VZUW+6kbgYRzsXpP/BjtVP9u6EbZopA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=dwCzATPM;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AF31606A684;
	Mon, 21 Dec 2026 12:11:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8AF31606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=dwCzATPM
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1797855110;
	bh=wSM6grtZwFm9wjqimRYjg+smhKAOgnPto7o0q5mm0QM=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=dwCzATPMcdblHqXL5GxRvUT3xM0uRXTwIQCTSrkEmh7bLzYq8Hn9ACAxpmOq3r20l
	 jxScgVVBdKmW/Z4I5O/ftq2DYGKtPrcUbqmS2Dcc0IPfCCtXorqFUoXQC3CTVvq8ve
	 mYEkjQGVzuBDOFxVM9oOX7/lpVYfUlhFzsfCLTfSuJRwwUmbOHE1mhDbbBlHLHDNsl
	 N6eO9JtP7G/5Lnrg6CptJHqLiuHdi4iWKGE3BBKS2oPeCDYvDN89S5BTst6myTLdSq
	 oAFKkvtlLWk85jL6qofUYOHuwWcISHY1Zg4wGThGEZvM2OGy70cQImVjQdZO25qJTH
	 wkfeBUFZt+iOg==
Received: from [100.64.1.21] (unknown [100.64.1.21])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange x25519)
	(No client certificate requested)
	(Authenticated sender: kholk11)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 051E217E043C;
	Mon, 21 Dec 2026 13:11:49 +0100 (CET)
Message-ID: <c81d217f-b47b-45bd-9201-b7437cbf69e5@collabora.com>
Date: Mon, 21 Dec 2026 13:11:49 +0100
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
Subject: Re: [PATCH 4/8] dt-bindings: timer: mediatek,timer: add mt6768
To: rva333@protonmail.com, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>,
 Sean Wang <sean.wang@mediatek.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Jiri Slaby <jirislaby@kernel.org>, Wim Van Sebroeck
 <wim@linux-watchdog.org>, Guenter Roeck <linux@roeck-us.net>,
 Philipp Zabel <p.zabel@pengutronix.de>,
 Daniel Lezcano <daniel.lezcano@kernel.org>, Thomas Gleixner
 <tglx@kernel.org>, Radu Rendec <radu@rendec.net>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org,
 linux-serial@vger.kernel.org, linux-watchdog@vger.kernel.org
References: <20261126-6768-init-v1-0-abc364a2447e@protonmail.com>
 <20261126-6768-init-v1-4-abc364a2447e@protonmail.com>
From: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Content-Language: en-US
In-Reply-To: <20261126-6768-init-v1-4-abc364a2447e@protonmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/26/26 13:39, Roman Vivchar via B4 Relay wrote:
> From: Roman Vivchar <rva333@protonmail.com>
> 
> Add a compatible string for the mt6768 systimer that is compatible with
> the mt6765.
> 
> Signed-off-by: Roman Vivchar <rva333@protonmail.com>

Reviewed-by: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>

