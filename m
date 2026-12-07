Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796682854;
	b=wTU/xUiR0g6gtMWem9WNnTzrI/JKzHWijdlQBnOdM+zbncLPEL08hvmOLsmUB4fjjRCy
	 2Md1G5tMIt4wDq29AilMe+4QwsPb000fAKEGiES4B5DCkLeI3UA5jbft047udCxyX5w1N
	 ZeZSaBbeqPCKu5Qti/MdPha1R3oil5W73AAve+LBabzWDkOpqFpgjCbDlpJBzyXNPEZ+h
	 +8TF2w2GG533fT6Oa3Z1S4WafIqaA3pkV12EmdkNDuBAF0I+jWyWwT7SGNbGO7k4bH/Yy
	 dJetWUGfGjrpiUV78RrX8R/etQS3qaWjPvhAt1ScV9vafoXp3GnrTWwgyIptueAo51w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796682854;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=y5I12yQI7SHW+Gb/Es886LTN4jK0B3EsD6CCUVt7KwI=;
	b=u4ZsbjweKeevVbnpJI0Q71PESW5rbXdnx1d8Ztvhj5MRuuhFmp0yTFCYl1keD/lvGn8Q
	 aYNamlo95kUX92jnDtAOTf7HuUdFv5Xg3ltne7fAkGcjz6rqYbud2fLTYkQrHo77nRFvy
	 iHHvL5htL1/ZIjPS2D2ds7ojYVef9Nv3sw3kEOKcZXzBN1KtxEuPxlsSIliypV7nGejyG
	 5FZl/b3s40YktRdjdZK3LcPXIyRBUZoFwuFM9vlGUvDrw1pvqCV3OH08q4FjDS9dmLX5O
	 AiMtG/gubJ72xOmNDMjTtT5qzgWm9YMDdFS1uBRtoTusljfzoS9LtV7jeG2wXoWQf8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CzUi8zWo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2649E606A33A;
	Mon,  7 Dec 2026 22:34:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CzUi8zWo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7779A1F00936;
	Mon,  7 Dec 2026 22:34:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796682853;
	bh=y5I12yQI7SHW+Gb/Es886LTN4jK0B3EsD6CCUVt7KwI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=CzUi8zWolsRAqDVP9CVrKPtucq8140FFlYBqe0rjdc/f+MdE7e9lIVMKGf7BXnS+V
	 GbAXbPo6fTnKVXYy9uEaLl9GZzRCa5YWZ8UHTdmCuws3/g+0qbZvnjxxs1t/SvvESv
	 IVbW4hDCduif0VNObHJNra2NNe1ds+9lnQCxh9dXPNMK4IAlRoF9B4niENNbmrp/1Q
	 mDd9OuV+dJ62yEXhkC5CHa73hOKIJEPMJNUi+ed1QzW1W6YRcqY95rGOcPIjSKr6L0
	 Wa+hDrL7X10yIvyAimAoYL7LLrFW56HcS74rtNAwFsGijmVMo/NHMxrdIrrQFwFUlQ
	 /1jFIo/dlnmZA==
Date: Mon, 7 Dec 2026 16:34:11 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Shiv Prakash Gupta <shivprakash.gupta@nxp.com>
Cc: devicetree@vger.kernel.org, linux-hwmon@vger.kernel.org,
	linux-rtc@vger.kernel.org, krzk+dt@kernel.org,
	alexandre.belloni@bootlin.com, wim@linux-watchdog.org,
	vikash.bansal@nxp.com, priyanka.jain@nxp.com,
	linux-kernel@vger.kernel.org, conor+dt@kernel.org,
	linux@roeck-us.net, lakshay.piplani@nxp.com,
	linux-watchdog@vger.kernel.org
Subject: Re: [PATCH v8 1/4] dt-bindings: rtc: Add NXP PCF8525 RTC
Message-ID: <179668285091.3541617.17180446727293726535.robh@kernel.org>
References: <20261207051209.1600357-1-shivprakash.gupta@nxp.com>
 <20261207051209.1600357-2-shivprakash.gupta@nxp.com>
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
In-Reply-To: <20261207051209.1600357-2-shivprakash.gupta@nxp.com>


On Mon, 07 Dec 2026 10:42:06 +0530, Shiv Prakash Gupta wrote:
> Add a Devicetree binding for the NXP PCF8525 I2C RTC. Describe the
> optional INTA interrupt used for RTC alarm and timestamp events, and
> the INTB interrupt used by the watchdog.
> 
> Add a property to select the temperature-compensation crystal model.
> 
> Signed-off-by: Lakshay Piplani <lakshay.piplani@nxp.com>
> Signed-off-by: Shiv Prakash Gupta <shivprakash.gupta@nxp.com>
> ---
>  .../devicetree/bindings/rtc/nxp,pcf8525.yaml  | 82 +++++++++++++++++++
>  1 file changed, 82 insertions(+)
>  create mode 100644 Documentation/devicetree/bindings/rtc/nxp,pcf8525.yaml
> 

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>

