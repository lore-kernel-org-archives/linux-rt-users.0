Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798245468;
	b=ZAzx3ILpAOtSqzc75t6V1+vUayjfTBALpkwR2af9Ry5D9vlAdzc42gwSG+R2U00xgxHB
	 upug3V8Jt4JwYcGq7pDz6QK/uorOIERgNrUDSYxSX9iNh1G6QNby8cDo/qlg1Uog4oquE
	 4T5UYFrj/IX1SkifS2xisnP49dUQdTGPN7i+cz+yhi7jaY9OZL1kssvLMphIMOOfwuQJT
	 YlFrWvMJyg/MQ60KEyT0GYYBFJahHp256EnFtdQIavrLXT4x49KlOPFlKbUIL4SkN8mZr
	 WMQu8orvzwoAphubKlChjHV07uGvHLb13O9aRqMP1ebm/CeMGnhgPOevsTjOGXePEQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798245468;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=JYKOQUxSpGM22lXNI4KxlD7hsPYHcb6a9H7XbzlH3bM=;
	b=4rLniSWUwp5NhtgB19aTKbZfRFsA4hjwR6vv0rmfIO2pYNs3xzlel1pA+hd7CCCd6/VN
	 h5f3BVleezM3aC09vZZYtvbKOVp5jeokvCZfB5bkGrbxoJ7SDjj1tQllBTsuvCFODACgI
	 2UAjHFucp7bfrK4xbmQzPcobfZSc8aQ2yhH9b27pPpXuwxTULYxhyKlwBknXQeNmR+Ahf
	 Q3/119o9IMkL3lFZKPUBFoi/VZ0CIl5bHhs6w/Oe2B5e3Vi/QM1m3Vg8lR8iVdQszCJC+
	 xw2uQQtXe8A+CvlPgyuQQR9j3kMJdQX6fQeUDj/iOk2agxEvMDJ0s13LCETPUP5CEMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wtc3SZd9;
	arc=none smtp.remote-ip=209.85.167.44
Received: from mail-lf1-f44.google.com (mail-lf1-f44.google.com [209.85.167.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 593B0606A329
	for <linux-rt-users@vger.kernel.org>; Sat, 26 Dec 2026 00:37:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 593B0606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wtc3SZd9
Received: by mail-lf1-f44.google.com with SMTP id 2adb3069b0e04-5c5c70874c0so1696439e87.3
        for <linux-rt-users@vger.kernel.org>; Fri, 25 Dec 2026 16:37:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798245466; x=1798850266; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JYKOQUxSpGM22lXNI4KxlD7hsPYHcb6a9H7XbzlH3bM=;
        b=Wtc3SZd9tWq83svgTlaz/faByL5+16ktznqEM87bEOiySzNpHjiwm6kOeaXOduLNLl
         NBTk4xmfDPRh//dAcueN9gGsmjjcMcB0fwtRtTQ9G+nUNI6KdRhtzstE8Cdxu0iP+DBG
         3aMPIIcTlVGBXB4VTlH22gFtgj7+hhXFMMwPTpLyzyI2KbEs64/cg20a6PJo2Tco0ql9
         XOrzQp57mDAW1QF7wovS/QYPSwo8s5XiQRbHHwDJCV6MKmdUSgITYYPk2NWjCp4yaxfQ
         3WOn6Z4gUQrHC0EWIrhtltzHnMoNKgcq3tDzGHhQLjI9i3du2cGpnyvulE1qlg8rJmYl
         CmdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798245466; x=1798850266;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JYKOQUxSpGM22lXNI4KxlD7hsPYHcb6a9H7XbzlH3bM=;
        b=psozDb7UaTm0Hm36sUKGyjKq1aPOuDzeO2UP+evuARjKqjAgIjRsIDCgZMOGNrqPiJ
         5olIX8yp59bJU08aTKZ46qyXJQ+sJtqnKtMOo/1J5UbQkIdgL38lTXIrNT/22oidWJfN
         aOLGwt9cVKNQGBcIe7aRh3ifqypAB1KbhoIU26dLcPYd3G4Ne4uUp8JpK2DXn/EU8pj1
         xXmlXEN72Gm91yQK1/EixcH8nHEPL28x8eW9HxbX10ZcKcK5Ay9wcT8FF5dYeEUJnRvf
         vLgH+1luqx8Ll7qadjhgJ/abCemuDb2RAFUERxGt2tPENtu+wsrFKoKH81XVjNOCKq9J
         05pw==
X-Gm-Message-State: AB4q+uG2p+aO9RwBo509QJ2RxIO0kT14Kceooa+XKn4svPIyh51mLrh7
	TdFgKv7Zyt7qiBh1Ys19XCVDOanj301yS2IkdqYVGS0KCFhblADYuSz8n+ZBGTn37E8=
X-Gm-Gg: AZFdTZdXoogxXXXZZcSQyZQMyyNK3rd3CXqf19cFbskM+HOrDtIpvvLY+I86zbkJcbP
	aVAuCbKUQofh2H1mANLhj3eq+sEZTeb31QPzTsYktmhEztOtrdFX6yHmA4DPn4Sbh4efNnfkpvb
	wM/hRBeIxLww+qH7eZs+oPh1JmAer4nSBWFTRaPy/3BCMwOzQ9OiLxObKOTZpGGPG0WrA4RWYyz
	Mha2dUokhxGBa5S6f3vg+inmJYjYMBg+ynDsOVKIs4Iu4R+E6RFqycfQImVNGBeMt+TEThTXLRo
	V08RO9sIgyg1H+ViDRGL9Bzzqxt4cfc5hTVcQfs2aJ9Z3ya31YsX9z2aExQz3k50iFzt577ygqX
	CZBLvUllHnZQboGaF58pvUKrhHrO3UJH9h+YI82RHeP+1M8RA1Dl1UY9PXUJTDLSENfHNh9rdpY
	oDVau8Szcxl0DUrZlAAbpScqgBC3ArWiDwjjK+KgfPJetulH8R7MJ5aiccEmt9QK9p211zRUzfb
	Z1WL6ljvMPZu508H3P2PV/vYHGxuvr4gbD3m5ueuJnqyGjdRXJfur28GMokOnmO48UZH1ijup3s
	ZcG4oFrO8ygdo5U5QfQAMgsyXEF5Q6o7qzrFDfOexB6cap6r0MjaEFuTGen2DrtmLkJ0J9jbUZ5
	lwBO5M6BVBL8rhN4ATGcn9ZJ98x8PMb0I5rbfM1BaMZdcwnsVhm8IKfzFqV4l4hmohXpfnEa9BT
	ViSeO2K9088HW/ocwT
X-Received: by 2002:a05:6512:3193:b0:5c3:9ce8:226a with SMTP id 2adb3069b0e04-5c5a3cfe61amr3621107e87.23.1798245466335;
        Fri, 25 Dec 2026 16:37:46 -0800 (PST)
Received: from localhost.localdomain ([176.8.6.197])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c5d1c4aea6sm1022782e87.37.2026.12.25.16.37.45
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 25 Dec 2026 16:37:46 -0800 (PST)
From: Yaroslav Hryhorenko <yarik13371337@gmail.com>
To: John Kacur <jkacur@redhat.com>,
	Clark Williams <williams@redhat.com>
Cc: linux-rt-users@vger.kernel.org
Subject: [PATCH 2/3] cyclictest: Handle a missing or empty /proc/loadavg
Date: Sat, 26 Dec 2026 02:37:43 +0200
Message-ID: <20261226003744.60649-3-yarik13371337@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261226003744.60649-1-yarik13371337@gmail.com>
References: <20261226003744.60649-1-yarik13371337@gmail.com>
X-Mailing-List: linux-rt-users@vger.kernel.org
List-Id: <linux-rt-users.vger.kernel.org>
List-Post: <mailto:linux-rt-users@vger.kernel.org>
List-Help: <mailto:linux-rt-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rt-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rt-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rt-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The status loop does not check open() and read() of /proc/loadavg. If the
file cannot be opened, read() returns -1 and the terminating zero is
written to lavg[-2]. If the file is empty, it is written to lavg[-1].
printf() then prints an uninitialised buffer.

With open() of the file made to fail, AddressSanitizer reports:

  ERROR: AddressSanitizer: stack-buffer-overflow
  WRITE of size 1
    #0 main src/cyclictest/cyclictest.c:2293
  'lavg' (line 2273) <== Memory access at offset 798 underflows this variable

Print "n/a" as the load average in both cases.

Assisted-by: Claude:claude-opus-5-6
Signed-off-by: Yaroslav Hryhorenko <yarik13371337@gmail.com>
---
 src/cyclictest/cyclictest.c | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/src/cyclictest/cyclictest.c b/src/cyclictest/cyclictest.c
index 58b56bc..3e9865d 100644
--- a/src/cyclictest/cyclictest.c
+++ b/src/cyclictest/cyclictest.c
@@ -2287,10 +2287,16 @@ int main(int argc, char **argv)
 				slash = policystr2 = "";
 		}
 		if (!verbose && !quiet) {
+			len = 0;
 			fd = open("/proc/loadavg", O_RDONLY, 0666);
-			len = read(fd, &lavg, 255);
-			close(fd);
-			lavg[len-1] = 0x0;
+			if (fd >= 0) {
+				len = read(fd, &lavg, 255);
+				close(fd);
+			}
+			if (len > 0)
+				lavg[len-1] = 0x0;
+			else
+				strcpy(lavg, "n/a");
 			printf("policy: %s%s%s: loadavg: %s          \n\n",
 			       policystr, slash, policystr2, lavg);
 		}
-- 
2.54.0 (Apple Git-157)

