Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444441;
	b=n/yxaQixkZDkAbbiQ1ezMR46/R1igNcDVWqfxHSQtsIrBrNEtpqb6Lbr9bDFJXDakrqC
	 zW6MXD3nDCfAfVqi6hOzqXTl1DWuq2ftX3icNc266aQev/l+m8dr/Z51HCQ+4VelFCanW
	 ZoCiTTgRXEwdVcq9XaSQk2Lj2nhqVZKZU+DulvSa2hGi8KsxqKtQucBjCyxPaWj0gVFui
	 rY0dNKtmUiqjpTc4fVWMNGflRbcw/H0AyS59u5EHek9Pl1UxFG1e0gFYlBZxSWhTuigEx
	 +FgTQZKx+c/2ndjFhuFuImDSPDwYcvXCfBwdkeD8bL37yGGI0/nj3WTlGsyF9eX4h5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444441;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Sender:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=mO8Q6dunhmX18GA1T0I4RLdk3dCDt/aAmd4VO11u3Ek=;
	b=jZztvoDcPho4CW61U/LQ0bHRL+3O4aeFtlhD9ZFibAF1xfhbESnY4n5Vmi+dgre4S6GD
	 5q/NLIj4Va12LGhk4T+gwujT24BuPaQQ/8gV25ynVvQNoZCCcDzy2zKeXznuIlB2rDL8J
	 75h/SmcJLJwfFpbYrnoZSBwhkHKEtvCY0tAhRdzhVaLcfplTCnj/xWx9yqyE/OPl242AF
	 nrhOboECL/CqMKQ4T5re7zRP5GPfLPCCAUBAhJozVklTXFehy0CzbOISs2IJp80AnzMAK
	 wD+rC5QHsLxpVgaXmvEeRK4Gia9r3P/oT/J5Qru+Mjla6FU7MWugJLw5Mxx/Eej0sBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=redhat.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PGs5Y2Yh;
	arc=none smtp.remote-ip=209.85.219.52
Received: from mail-qv1-f52.google.com (mail-qv1-f52.google.com [209.85.219.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DACE5606A681
	for <linux-rt-users@vger.kernel.org>; Wed, 16 Dec 2026 18:07:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DACE5606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PGs5Y2Yh
Received: by mail-qv1-f52.google.com with SMTP id 6a1803df08f44-91c1f548f87so25927626d6.2
        for <linux-rt-users@vger.kernel.org>; Wed, 16 Dec 2026 10:07:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797444436; x=1798049236; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=mO8Q6dunhmX18GA1T0I4RLdk3dCDt/aAmd4VO11u3Ek=;
        b=PGs5Y2Yh/qwCPkisc7CB4xZxc6FNE+LhBUtcSKa8gRJlD1TPlHVqewZd/h0N82xBrK
         Zr5JX6O5NyMKA+/aY9hhMqJQ+EkaEZihHd8grtjEpL3FHa+dXb1Cf+1P4AJp968APRyV
         b8qd/7ezkeUn7CvazU8jdFL1Iz+NJOQkdqbqiOC4811zxw2V/r/uhiNNfROKM2SHUopO
         uNC79v55jtlJwi4/0oYWl4LMPWdahubpGa6b4ZK+sUB53TPgFHmCfUvjOl0NVGsCbzQ7
         UrLUCnIEIU/guvT5VzmxY6/yPd0YZVc3GHocSezKHDKGYnHT/pIzOiWmNPP1BAmnZzKh
         Hzpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797444436; x=1798049236;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mO8Q6dunhmX18GA1T0I4RLdk3dCDt/aAmd4VO11u3Ek=;
        b=uZvYOWksS6P9anH63I0aqIujvFHN2fnFHkDGL+KMvAzADih7EQNF00a4o9DRdQYR2s
         no9wjgZMI09qbaCILDDajD+nsFm1oeJCoU2OemZdFhJpql1ZUbIrsKCbFypoX+NaF9Gg
         Yu2D1z/MhrI86IzIYJK4C1Nrt7EvaxIZ4BmP3r5Pv4SKs50Bl+HHFHORpRwxDTkm3fGi
         T1UttCA6fSowQfsQ6Y7JEcvTHA1Am9ISESVyJzj9U/7fD+xhcpYv207teww0yoLlnlPI
         WJqslE42Fg62xmEoVq3Kobonvp/8bXP7QEGUgcQtOp0aHOc+hpZt7QzxupGbaZk7xmwm
         js0g==
X-Gm-Message-State: AB4q+uG/qVzJMtQRAu5hBaDTfgjezVlIRWpRfbPSxGpnOzxVwiW1odYj
	Q8wUvkO6TbFayxWSNEoL6z16IAGD7LcfYavVTAjWi2VSGwBg/ieOr+s7ovpsIA==
X-Gm-Gg: AZFdTZfQxx7rRpV/gOp4/LzA437tRcoBDYgov6z/WhjXwxeSkdSPONxxnKhbjK0UCiz
	zRmtfEDtAzGDhHcpS80G4UOVCGaorKxicBKZUTxvJlMX34ghsB/lgvKiUJV/W40tK2XvykXzPoz
	boB65HXc5FPJgu9BTvseMmvcQpauKX8q8eHVJ34GYtkyE4VKaBwwNe9A5r+WTaPm09jBnwYEf37
	U1z1sxlNJSsBgCI3yvVA6ZF3dulKrJ2RnZKC3LtipbRez26DhqK/0ZGS9UuAvoQI0BaETsgtxnK
	GtujqVSE74Lo9B4fztPHzaGZDHwlm7Mlt3ptmY8aEhiRic6+n3TSYchXE9Azh+g3wDkVjGNHbra
	WkLP+8BQ5p1YwccbyDzExt8K6Urb4p0l4904LkjkXuCQwOnBDFJl+CCaFQOx59GuJ47JWVc/xoJ
	7OQgj58PgFyAil/ZapvIJHALPs9R8gJR+r5V43GGhlR9PTUvsCVGNRsbkRTrW2eDd9ErkSKR8HN
	s/NIXDwe3qyYwkTTqaVpidx1oCyrAAMcMdl6E0Ud87Z+PKGDe6rcKB98nJ4Z3ToN3birHGyL5R3
	aHvVu5izqJp1vBqviVlYvFBeKX3wO2/IbXIPqanNPNGsgd8K30iLSUt32s7MyQpcKBGxwhdDJ+M
	D98h/U1GIw0m3KWxC+1kh4UH5nMVd5TBspPcvJwzL9+MZ3A==
X-Received: by 2002:a05:6214:2c09:b0:924:39bb:387f with SMTP id 6a1803df08f44-92439bb39c9mr46916986d6.22.1797444435674;
        Wed, 16 Dec 2026 10:07:15 -0800 (PST)
Received: from brigit ([174.88.40.130])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924355bda88sm23700826d6.5.2026.12.16.10.07.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 10:07:15 -0800 (PST)
Sender: John Kacur <jkacur@gmail.com>
From: John Kacur <jkacur@redhat.com>
To: Luke Yang <luyang@redhat.com>
Cc: linux-rt-users@vger.kernel.org
Subject: Re: [PATCH 8/8] python-linux-procfs: Fix the license string in procfs/__init__.py
Date: Wed, 16 Dec 2026 13:06:52 -0500
Message-ID: <20261216180652.68092-8-jkacur@redhat.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215220604.1322180-9-luyang@redhat.com>
References: <20261215220604.1322180-1-luyang@redhat.com> <20261215220604.1322180-9-luyang@redhat.com>
X-Mailing-List: linux-rt-users@vger.kernel.org
List-Id: <linux-rt-users.vger.kernel.org>
List-Post: <mailto:linux-rt-users@vger.kernel.org>
List-Help: <mailto:linux-rt-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rt-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rt-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rt-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Tue, 15 Dec 2026 17:06:04 -0500, Luke Yang wrote:
> python-linux-procfs: Fix the license string in procfs/__init__.py

Signed-off-by: John Kacur <jkacur@redhat.com>
