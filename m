Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796665198;
	b=0k4bvaYPSkRTtcxZIW6qaC6Xwyn6F8jLVPPjBa43R5HhGD/L+09eHb4r9q4ANDkgYY3A
	 qM5q2Lqg/LgX36/prR0TY35+VeHAtuUKyc8+wGl0IhNHDARNCRSRLdKSYRjmEdSBYZoyw
	 fegXPzTuVnqcYxhdXl9Dy4boHrmyjpsrHgYwdlX/ehfW3Xcd8/GPBpLoJof9sTDpNbFHA
	 9yU8NqTFUx2uUesSVNFTkbDvAnmnVVyLA1wmrc1K1QU77uKxKM5Abt9KktB/z+4k6pjQA
	 QktaTDxhrXs3Fpmt8BbT7YSTvJYtBfd6KjP2ibuy9Ttl4hu9DWlc+OB26i9vLWFGqJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796665198;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=UTsMHTMwj6S2Xv6GTcP/1CuWgO0FbTQfLgkemG1A3Sg=;
	b=TotkA6+KQW5Ke7eB0nJpO2l4NsScWnwjxQCvDxePrcmpzB7avuIR9rBqcpIiI9DXpT03
	 ZtuewwQAHlqy+gA05+BtTXLTeCWN0BJ6xc/BaQOZotTzb++anuLTBWtgEYVkI+2SnIaBr
	 ohk2t7/KuE11nbA+g4s5jfo3kQ7kHGpO/MZsfpozYV/xMsoP9z9ezGp+0f9GuQ1scELu0
	 THAcMtKQw24I424Tdpl5+JWYbKD9X5pVw0WdRVGHNNl96TN9nn0mBGY/PyieB7rMiE+Bx
	 4KB/msEB/CJnCmSrhJRDXOOS/QRTizBTQqhUEPbJBcX9BISJp+KEcQ7qrUAk+Pt9TNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AYxbi9+j;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E6E5606A31D;
	Mon,  7 Dec 2026 17:39:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AYxbi9+j
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D32ED1F00936;
	Mon,  7 Dec 2026 17:39:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796665198;
	bh=UTsMHTMwj6S2Xv6GTcP/1CuWgO0FbTQfLgkemG1A3Sg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=AYxbi9+jvZOmLgNsWb+ecBC9DBKqL1zhDpe/iN6cOKEeUlln6mJK4Nu6KIgijq2B8
	 /9R+0fjvyS49B3A8yh/yxe18ZKsTv6ZoVL3sJHv4fy0pU5ITMQnh66WqrdpuCUIWIz
	 80Gr2VyLTF/BVH6hGKy6XzjJpAwsIPHE9JruReTQw+oRIYBzWEQ4Jpf29vm+loIOkm
	 ra9ZeTfpPJxWiJv71yeo2pPdAQGbRuIIC5NuG1g+X5IX/hKd/ghNuIg1EEM3NT+rYv
	 nKRtWjSqCvDY9LbNswiPOmWi4PAlpojA9C4+xANfiTlP2vf2ktqfTsnQ5r1iYU81SH
	 c5bGYmsC5y3uA==
Date: Mon, 7 Dec 2026 11:39:55 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Roman Vivchar <rva333@protonmail.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-mediatek@lists.infradead.org,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Philipp Zabel <p.zabel@pengutronix.de>, devicetree@vger.kernel.org,
	Thomas Gleixner <tglx@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Sean Wang <sean.wang@mediatek.com>,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Radu Rendec <radu@rendec.net>,
	linux-serial@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-watchdog@vger.kernel.org
Subject: Re: [PATCH 5/8] dt-bindings: interrupt-controller:
 mediatek,mt6577-sysirq: add mt6768
Message-ID: <179666519538.1400890.16393059414907878576.robh@kernel.org>
References: <20261126-6768-init-v1-0-abc364a2447e@protonmail.com>
 <20261126-6768-init-v1-5-abc364a2447e@protonmail.com>
X-Mailing-List: linux-watchdog@vger.kernel.org
List-Id: <linux-watchdog.vger.kernel.org>
List-Post: <mailto:linux-watchdog@vger.kernel.org>
List-Help: <mailto:linux-watchdog+help@vger.kernel.org>
List-Subscribe: <mailto:linux-watchdog+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-watchdog+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-watchdog+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261126-6768-init-v1-5-abc364a2447e@protonmail.com>


On Thu, 26 Nov 2026 14:39:58 +0200, Roman Vivchar wrote:
> Add a compatible string for the mt6768 sysirq that is compatible with
> the mt6577.
> 
> Signed-off-by: Roman Vivchar <rva333@protonmail.com>
> ---
>  .../devicetree/bindings/interrupt-controller/mediatek,mt6577-sysirq.yaml | 1 +
>  1 file changed, 1 insertion(+)
> 

Acked-by: Rob Herring (Arm) <robh@kernel.org>

