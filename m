Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444433;
	b=uCf01KGuPwprtxU/tMAaRWb36Muc5Ki7/NggIIQf2wDKZFJiDkJFfBUDn1r4/r8IRtPT
	 62yousncJ5lI/F3l1ny3fSPmiKZ5lSPcz0KLOTmjsqIS/FJs245QjQPaqpV6nVw3RcTOi
	 Tlf6T4sTMe5dSUJfHfzhx7V2BvUzS/bWeQvOyAQjzbZZIQ3GEXHBAdIj5CJUgbeYacDS7
	 W1PjuVOufwu+xk8BDngUpZm0vs89JNbfwpSTP77/au7bw0Nytuu/0uqJbyoNd9W2CPAkk
	 K2Wg0HvEUaPnJKLu56qT1IpjyYa2eGXfuJ7s9bFTRyj3IBgHDqt033le49LHP4kKWOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444433;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Sender:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=tHRiqe5ku0beHlajM7Q0xKbh7WREy6p0nzyhoPQ1O9o=;
	b=UgSDXmo/s9nMgT8gdHTjGqZ8BZ0PgTF9ukk4Ltm/NY0Igfl2ZFt/u4NJ20ryGWOCqvQK
	 PWsN15bWqCwwX+PKxDYTE4ku813oZRsTwUXw2cjXDI2qL7r46jbXmI16GY0PoCdgVD2Fo
	 irqiNSA/t45ikMaR7Tzie9bGlfainuOKtqLWc52YTpOB2eYwLdDAxKEL0ZFB3GtkPZZS/
	 /wWlmzJwQQlQEmHw0XZRjA8pC0IMZFko0qCOjcjm2SLqAcIIGSA6J5BIGmcuyRe984WRM
	 dpsCpeNTWmIOyC3qBo8hV3eQ8CoUoUrgCsT8A/bJygwEdG4DeUXuNMPQ1TVpfq8mJuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=redhat.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qcUKJyW+;
	arc=none smtp.remote-ip=209.85.219.42
Received: from mail-qv1-f42.google.com (mail-qv1-f42.google.com [209.85.219.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE6C5606A337
	for <linux-rt-users@vger.kernel.org>; Wed, 16 Dec 2026 18:07:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE6C5606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qcUKJyW+
Received: by mail-qv1-f42.google.com with SMTP id 6a1803df08f44-91f0274f88cso25308346d6.0
        for <linux-rt-users@vger.kernel.org>; Wed, 16 Dec 2026 10:07:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797444429; x=1798049229; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=tHRiqe5ku0beHlajM7Q0xKbh7WREy6p0nzyhoPQ1O9o=;
        b=qcUKJyW+WjTOD/QAO7DoOJx3pDotQhG86QGDTk+tw+p9SPLGwupFHiz5MI7+7MS1ah
         6nhomph3d+6cSa8rRwyPSSuQuitNXvlOK6T7LTOJeezAsLqRWPOlm7btG191rBSGSerO
         j2hubUe0GhDb5t6pmcn59J2pqzeLEduVSgkudaw51IrQtYMsAfFHngsXbxIuOjePfbYA
         VwWZ50Nwf1fsHKRs4u74dr3zCI/RlJGnqKqDM5ey6Xzs+eb+NAXjrhGYMpmEtfQ4rVln
         lfxzjOw5sALSOkE8gfoRELLUInBvsHOlUzUpFLHNgXo6KnTdPyBv+BaZuu8oGS0VwiYd
         JZgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797444429; x=1798049229;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tHRiqe5ku0beHlajM7Q0xKbh7WREy6p0nzyhoPQ1O9o=;
        b=P31j2yPzuR1gXJSmwK3h78vmkHiPzi9cka6aV0n5bUZL5WgGyeOQ6NjVM1vSnSpr/6
         MO/h6N8wrSgCBKiL+yxlachT2AtESVZ9Mf/fQs/whJ9T+DxADrHxTdLiNSv9vwX/I1wC
         E3R7M3F1/1WmjWn66mNTMxnkeGYOio2edbAHGzxTJiH+Y6wKRga2RtPNXdIhihSz/WEe
         flivOCjHT3hofcOZKAHz8QZDJGWc7eZDkSYrCk6CXSUHYQBkgVbxXwigpZh3nMaaJVk2
         wEmbmbKp58KOJ9AVhJma8PegncCdpjt5b1TQZrdIXvNhK61GyYCue6ltQk7HenKacTQg
         PfrQ==
X-Gm-Message-State: AB4q+uGmmH7wBbA8+ipsmE1JbNoEZxaizkRjXzPyP25p13br49EJAnuX
	OleOdmiNzRHboEhwUlMNRZLE0DRNCqRoeOdJHf5LfStKhn0OlNlLbE4m
X-Gm-Gg: AZFdTZeRHqIzWFkNcnVvpz9hL0WfitCcI07avJMWPPa0Ddom6i1gmh/Vh07ejR1RnJ+
	ml6WiCiMXIZK26ihmicJqXEbAFPRfHviRbmwwV2ZsKF+DK5/ttcRejEinUGCTd8HxqWCWvNZsiI
	mf0TFkaHIUqGuLJWTrRl2LoAa0ZLwKK4Jp9zqC7Bbrxtdr6Qa+a3jeuf66LcAZwT5LRL+PYuKnY
	kp1h8SZEsd/QJYctuzcL+bCbbbfndG+28wHdxHndzXVvyqcpndhvbRpnYqrnLH4iO0YCNNXh8Ax
	RoWRXeJ8b4aucGN/7CjX2BXrcuNrBVrOcBv6uWyyH7jdri5Ye/WqFUFngMfjLqFDOWfEWwXameI
	oxYmY31WL3KMVGwkLb5adHNyvvgtIZxgij0f7fGNYidpznNdiNeqFIWKcj9nQiwojwXMU2yhNvC
	7PB/9zqgMPcb5AtcXgEXTaF7TVrha4FZUEgQWbOMnkidA6HLK8UAHkoLFPWmHZ9j8deJbIZWyji
	zZEpKozDek8QTKE//Uw95Oflx3oh/mrL5kqJMu86E92XqQotrE1fd5f/ZBmppT+7bZrKGwKVwzI
	ruRInHwIL0gl8vNxeB0JzWzXCHnBInFMeML8cxVStUEDJN/ZTXC7vosxnBSTQCa8KJQYZ8+eBDE
	6VIaqE/NKNZdzgrmy+wmyYr4W
X-Received: by 2002:a05:6214:4955:b0:923:dede:6c27 with SMTP id 6a1803df08f44-924368a7e69mr51334166d6.51.1797444428686;
        Wed, 16 Dec 2026 10:07:08 -0800 (PST)
Received: from brigit ([174.88.40.130])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924355bda88sm23700826d6.5.2026.12.16.10.07.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 10:07:08 -0800 (PST)
Sender: John Kacur <jkacur@gmail.com>
From: John Kacur <jkacur@redhat.com>
To: Luke Yang <luyang@redhat.com>
Cc: linux-rt-users@vger.kernel.org
Subject: Re: [PATCH 1/8] python-linux-procfs: Add a README.md
Date: Wed, 16 Dec 2026 13:06:45 -0500
Message-ID: <20261216180652.68092-1-jkacur@redhat.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215220604.1322180-2-luyang@redhat.com>
References: <20261215220604.1322180-1-luyang@redhat.com> <20261215220604.1322180-2-luyang@redhat.com>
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

On Tue, 15 Dec 2026 17:05:57 -0500, Luke Yang wrote:
> python-linux-procfs: Add a README.md

I added a "Sending Patches" section and a newline at the end of
the file.

Signed-off-by: John Kacur <jkacur@redhat.com>
