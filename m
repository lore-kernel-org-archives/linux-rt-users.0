Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798245469;
	b=K/jjK83NNspAtL2970noqaBGAP3wjNq7aLMXCFSX5GyT7Ufxr/Sy+zUj92Fj7Vax4tIy
	 PM7FnCWPmZrtvDaiaEkjUImB6k5ddXr+X6eoH5A6chy7XXVh775XkA58agJ6auTeCPtvI
	 kxssnYlyy0V3H6pp15NeOQXYGTmMJunusKbO9BR0Cs4jw+9i4ohqkRE1D04asadlynWWO
	 oyt8uJm0veo8H/MUNaEJEqClhIgL1keuGrJ+vQb1kkRu46bZiQ/cqGi31FbZKoUNGOcI5
	 iAPfedT3v1CFjAEIl7QBWRNckK3M5TxYazUnCUTJNSSa7g7nB58oXnczuwVno9Zo2/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798245469;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=69OLjn4T8KDhOh7KOjMnsn3CF7DdZHilLBMXvM4Dl+w=;
	b=URbXHqyUxA4InQkKIGq4BypacM1M0joZBSIq9bWcNVHcf0Hs9FjdFr9Lx5UCRPz39mBo
	 TCm7nn3JeXors+zjaR6XEU4teHw9Np2Zg0clKey3ft9g6B6QG8cl2nA7NXIqH139dxa+a
	 Dd8B7MVmxNDvAjrjBS/DUuP6z+U7qNLZt7gUxyT0ag3LBR9x4ZlvGbQxFTELhdQiRxrky
	 Fu/yWO5jVDymTwR/eTYahZxUMQqjMTFjw69XYM+Lp8g1IPSQ909GhWySKrVHKQ2hFK+TY
	 JvroLqqwRIQ3YEKmHY+LRcwIQcGEvmv4TfYD5K9difMU5JJyS+yof2IdF8LLFbTvlWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZlmQ730R;
	arc=none smtp.remote-ip=209.85.167.53
Received: from mail-lf1-f53.google.com (mail-lf1-f53.google.com [209.85.167.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4AC1606A334
	for <linux-rt-users@vger.kernel.org>; Sat, 26 Dec 2026 00:37:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4AC1606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZlmQ730R
Received: by mail-lf1-f53.google.com with SMTP id 2adb3069b0e04-5c5d07c20a7so1122242e87.1
        for <linux-rt-users@vger.kernel.org>; Fri, 25 Dec 2026 16:37:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798245467; x=1798850267; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=69OLjn4T8KDhOh7KOjMnsn3CF7DdZHilLBMXvM4Dl+w=;
        b=ZlmQ730RdIZfjor5uU5GyHbbtadFeP/94+svQIXCorzUF/pLhC3O/y6qRtEwk0suQJ
         zQ0coWgcgco39ck4Lt/BipkgrpGfoJuubmqZg0BJ+bLayExfXOSrQIS5kZYlcPF55ADo
         8F+cx1G8q2cXbDxQXg7Tw+lCLXCnOgO3wP7JcuFw28Grm5X0nfI54riXo7zscPah47Dg
         XBQxkMjvOikdU1Pd7FHFzMtSA8BniiUMH47OZ8SkEJLvb7ZHOxRvjUltXDkAdbWPGj4a
         wsizVwUvPaZXC04W30E3SYFftFHG7Zwe0ss/s25bfNw1GJbXBvIAGPU6nZBsl66tf7Hs
         GtjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798245467; x=1798850267;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=69OLjn4T8KDhOh7KOjMnsn3CF7DdZHilLBMXvM4Dl+w=;
        b=rCE5NdNOhVAMmCd8RL6f1dVLaSmbok13qJf8OTfhNwWLHF2Gwp7OiZys65R3DI4P22
         xg/29z8zbGIz7iXV4jb5XRwYySUfnoHQwnZvHk5ioFVR5zc1+60aVwODSWujLkCoT9jX
         CIyR3Q91dN0THhG2J/0R/bbjGC9FsbDn55sSEh96OmPJjfqYn1/0UPiYRhd1hZ8tEwJ+
         b+FWs6BF3xxdZ5mjXO2JC/Q5vN5ZyXIjYOn0Ws1lMjpvfoR1yS9B7t2zLQUXPs8u1Ui5
         ewZUTTTZ+FfnvxAY/k+3aULb/o7mX8LPWdIVVXpz47lxmaCYPNMMVF3WxNtZzLewyJ8O
         FInQ==
X-Gm-Message-State: AB4q+uGgUh51gljeMEVbz3pC1VjndeeyEO/f7c+qkvxSpPE6gcMAkLu/
	Oi+VRR5Va28C+6fw89s2plHvm5uencD5/lwFSnHRZ3Bo9QtFV+eO6Fe2CNruAuTo8jM=
X-Gm-Gg: AZFdTZfpGgFgpEAFTjpGsZibd6gMO9ID1Ve86IQMnWJ93reOG+RAvYS1bcmZh3pjN2p
	pa7ZJtHhnIZrOnTPpf7cxKn7p+r0XP4xXprhzQDs3V/b1Yr73y8jXXmKVmfB6r/vm1m++m9jwnb
	0kMwuStdNRWBJeAen8V+Ztz+2OLMEoSl72nYqOXLICyRu5sytc28rAXIiiDwuyuoJCD6d+A6m1R
	AwpK2Z3UXK/4yNMQN2oQXvuDN72UjWVZ7aavZLAl1gI+HY2wCewc4Q/ZyvVZpghEa8mBzLcoGoO
	LM8MKjT0wgsZpQD2YsAa0OS8gOJ7NguhnwQbXIj21egFgxc25+QMd4BJUAbDdsp3g+EaVzfZj7y
	DwDwgC9s1N/vJX1akJxDOXdVNldD/QxTxL2xgQtHyTXzZg8mcWYujGj7cdVxrz/JqE2uhTmVVdH
	tqd6cNhNilm9EFqaE94w9M9vNlNf66CLJHcUy16pIaa6XNl3Gxfji3VQN+NlATXkIuxj73tkiDq
	/+U8pMF4kycWuYU0xnny2brWVuBe/VrD1YmsvcVVthFUvXZ7ySr8zXnv1Nt1Bhof8kohsS1LJEJ
	/x+5jOCR8q4OjnZyLXWJ8FmBCPlBNd+Gg6Ze98KD4U2nBZfDK3DmbbzKTRlSWS2wgNf8pO3Mv4p
	6Pw8SaPtAHE69bmAMQP9llG1q+kURtc8E/mBD1gH4RU/T0wBo+enoyUsUcgylXJvBSKLAKqJthm
	/gSgCMQpCOhCQLr9mm
X-Received: by 2002:a05:6512:3f14:b0:5c5:75e6:5029 with SMTP id 2adb3069b0e04-5c5a3d2fa9cmr3101419e87.48.1798245466806;
        Fri, 25 Dec 2026 16:37:46 -0800 (PST)
Received: from localhost.localdomain ([176.8.6.197])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c5d1c4aea6sm1022782e87.37.2026.12.25.16.37.46
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 25 Dec 2026 16:37:46 -0800 (PST)
From: Yaroslav Hryhorenko <yarik13371337@gmail.com>
To: John Kacur <jkacur@redhat.com>,
	Clark Williams <williams@redhat.com>
Cc: linux-rt-users@vger.kernel.org
Subject: [PATCH 3/3] signaltest: Handle a missing or empty /proc/loadavg
Date: Sat, 26 Dec 2026 02:37:44 +0200
Message-ID: <20261226003744.60649-4-yarik13371337@gmail.com>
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

signaltest has the same unchecked open() and read() of /proc/loadavg as
cyclictest, and the same write to lavg[-2] or lavg[-1] when the file is
missing or empty.

Print "n/a" as the load average in both cases.

Assisted-by: Claude:claude-opus-5-6
Signed-off-by: Yaroslav Hryhorenko <yarik13371337@gmail.com>
---
 src/signaltest/signaltest.c | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/src/signaltest/signaltest.c b/src/signaltest/signaltest.c
index d8cda97..9246339 100644
--- a/src/signaltest/signaltest.c
+++ b/src/signaltest/signaltest.c
@@ -520,10 +520,16 @@ int main(int argc, char **argv)
 		int fd, len, allstopped = 0;
 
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
 			printf("%s          \n\n", lavg);
 		}
 
-- 
2.54.0 (Apple Git-157)

