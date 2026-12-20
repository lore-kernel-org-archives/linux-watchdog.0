Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.145
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797747018;
	b=XWgnHdhcQ53lNm7DS44fcknXNbfGnhE+4GbhsVnMPKx2x2R2Oa9bxjaiFJLH2KzIEQ9X
	 OsIDEMytpuH6kOpKGi/E9HUQfLUsgNFfVZn7kMNAB5+lon9Tq7PNdrejpiJj1TtqQtXMa
	 KamdRXgaHdOQ8GCtrJ1qrDG7mkdY5yburZ6NQZZ9/HfcAK1Y6tLx1SzKZbXLS4tbKsRE5
	 42TohWVSsjAPSdJP0abDxE4D/LQlePNtpiiaytgAC9PCTqIe1uHMPm00BWnKqe0YppKkp
	 wMvqIJShqt1qJnJZh0z5+DNbGolVs19/zRV3d7msRCUgsZnm5dVKixG+nsKo0NmxMeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797747018;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=lNiCbwC89Rua1IZZA7KEpyKUqMpWF1W4UeVyr8C5bpI=;
	b=pY2tMm3dk8omtczaqptCebMVF22N71pZ5FDDfGNpfx87B3aZcHZgpxr5UeZrAVY5z6JO
	 3TALz4pyTzyGCjubh21s05+3oeVjuRerP5l69bS7CQUs79SU/A5Ap4zRvmugAhWKYmRy2
	 oiX6YT3ywzTl88EXEL+OJjGyyy4Gu/PleY9NTBmk3jQ0NiYX+POggrXBYO83BLoZLiLy2
	 dWThRV1TOgATf+Xeyf1qHC4UA9CZZLfufrE8ZikFqxquCR03xphjHnGKcGpG60R5g69vH
	 0ePzDyHiSNx1GFKIX3tKmXT4/rbilRzIcYk1HP6rI47jlRTJMgDxrWhCCC5Avo6tABw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=xiaopeng.com;
	spf=pass smtp.mailfrom=xiaopeng.com;
	dkim=pass header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=XUmKJsM3;
	arc=none smtp.remote-ip=115.124.28.145
Received: from out28-145.mail.aliyun.com (out28-145.mail.aliyun.com [115.124.28.145])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C97D8606A31A;
	Sun, 20 Dec 2026 06:10:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C97D8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=XUmKJsM3
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xiaopeng.com; s=default;
	t=1797747014; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=lNiCbwC89Rua1IZZA7KEpyKUqMpWF1W4UeVyr8C5bpI=;
	b=XUmKJsM3DfZyxrz1g8KKf9VE1GQVHbcE0CiL6hgOMI+sIcRPb6p7rdSZqEdgOp6RdlVhKO1bRpbKhSAribg5QIohHUPGpdaPEEZ9I3WunKRo8ADHDHLOR7lVbX52lAQd/bZfJ5Vv62xENUTTFigg/EbT7HtKHGUutl+kD5fLOk0=
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.0872124|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_regular_dialog|0.0048588-0.00255145-0.99259;FP=16885036914643053810|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033071069091;MF=liuc63@xiaopeng.com;NM=1;PH=DS;RN=7;RT=7;SR=0;TI=SMTPD_---.kS-me8o_1797747012;
Received: from localhost(mailfrom:liuc63@xiaopeng.com fp:SMTPD_---.kS-me8o_1797747012 cluster:ay29)
          by smtp.aliyun-inc.com;
          Sun, 20 Dec 2026 14:10:13 +0800
From: Liu Chao <liuc63@xiaopeng.com>
To: Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>
Cc: Liu Chao <liuc63@xiaopeng.com>,
	Lin Qiaojie <linqj@xiaopeng.com>,
	linux-watchdog@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] watchdog: pcwd_pci: do not report a timeleft the card never sent
Date: Sun, 20 Dec 2026 14:10:12 +0800
Message-ID: <20261220061012.1702953-1-liuc63@xiaopeng.com>
X-Mailer: git-send-email 2.50.1
X-Mailing-List: linux-watchdog@vger.kernel.org
List-Id: <linux-watchdog.vger.kernel.org>
List-Post: <mailto:linux-watchdog@vger.kernel.org>
List-Help: <mailto:linux-watchdog+help@vger.kernel.org>
List-Subscribe: <mailto:linux-watchdog+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-watchdog+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-watchdog+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

pcipcwd_get_timeleft() builds the remaining time of the watchdog from the
two bytes returned by the card:

    send_command(CMD_READ_WATCHDOG_TIMEOUT, &msb, &lsb);

    *time_left = (msb << 8) + lsb;

send_command() only fills in those bytes when the card answers and returns
zero when it does not. The return value is ignored here, so the caller is
handed a value built from two uninitialised stack variables.

Fail the request when the card did not answer, the way the temperature
helper reports a device that cannot be read.

Fixes: 58b519f3e5e4 ("[WATCHDOG] add WDIOC_GETTIMELEFT ioctl")
Cc: stable@vger.kernel.org
Signed-off-by: Liu Chao <liuc63@xiaopeng.com>
Reviewed-by: Lin Qiaojie <linqj@xiaopeng.com>
---
 drivers/watchdog/pcwd_pci.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/watchdog/pcwd_pci.c b/drivers/watchdog/pcwd_pci.c
index a489b426f2ba..451ccac5289c 100644
--- a/drivers/watchdog/pcwd_pci.c
+++ b/drivers/watchdog/pcwd_pci.c
@@ -417,7 +417,8 @@ static int pcipcwd_get_timeleft(int *time_left)
 
 	/* Read the time that's left before rebooting */
 	/* Note: if the board is not yet armed then we will read 0xFFFF */
-	send_command(CMD_READ_WATCHDOG_TIMEOUT, &msb, &lsb);
+	if (!send_command(CMD_READ_WATCHDOG_TIMEOUT, &msb, &lsb))
+		return -EIO;
 
 	*time_left = (msb << 8) + lsb;
 
-- 
2.50.1

